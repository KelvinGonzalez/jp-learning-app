// background.js (Service Worker)

let socket = null;
let currentIp = "";
let isConnected = false;
let currentActiveTabId = null;

const videoStates = new Map();

function connectSocketIO(ip) {
    if (socket && (socket.connected || socket.connecting)) return;
    currentIp = ip;
    const socketUrl = `http://${ip}:3000`;
    socket = io(socketUrl, {
        transports: ["websocket"],
        reconnection: true,
        reconnectionAttempts: Infinity,
        reconnectionDelay: 1000,
    });

    socket.on("connect", () => {
        console.log("Socket.IO connected to:", socketUrl);
        isConnected = true;
        chrome.runtime.sendMessage({ type: "connected", ip: ip });
        sendMessageToSocketIO({ status: "Chrome extension connected!" });
        chrome.tabs.query({ active: true, currentWindow: true }, (tabs) => {
            if (tabs[0]) handleTabUpdateOrActivation(tabs[0].id);
        });
    });

    socket.on("message", (data) => {
        console.log("Message from Flutter server:", data);
        if (currentActiveTabId === null) return;

        try {
            const parsedData = JSON.parse(data);
            const type = parsedData.type;
            const payload = parsedData.payload || {};

            switch (type) {
                case "control":
                    if (payload.command) {
                        sendControlCommandToActiveTabVideos(payload.command, payload.time);
                    }
                    break;
                case "subtitle":
                    if (payload.text !== undefined && payload.channel) {
                        sendSubtitleToActiveTabVideos(payload.channel, payload.text);
                    }
                    break;
                case "clear_subtitle":
                    if (payload.channel) {
                        clearSubtitleInActiveTabVideos(payload.channel);
                    }
                    break;
                case "style":
                    if (payload.setting && payload.value !== undefined) {
                        sendStyleUpdateToActiveTabVideos(payload.setting, payload.value);
                    }
                    break;
                case 'set_time_offset':
                    if (payload.value !== undefined) {
                        sendTimeOffsetToActiveTab(payload.value);
                    }
                    break;
                default:
                    console.warn("Received message with unknown type:", type);
            }
        } catch (e) {
            console.warn("Error processing message from Flutter:", e);
        }
    });

    socket.on("disconnect", (reason) => {
        console.log("Socket.IO disconnected:", reason);
        isConnected = false;
        chrome.runtime.sendMessage({ type: "disconnected" });
    });

    socket.on("reconnecting", (attempt) =>
        console.log(`Reconnecting (attempt ${attempt})`)
    );
    socket.on("reconnect", () => console.log("Reconnected successfully"));
    socket.on("connect_error", (err) => console.error("Connection Error:", err));
    socket.on("reconnect_error", (err) =>
        console.error("Reconnection Error:", err)
    );
}

function sendMessageToSocketIO(messageObject) {
    if (socket && socket.connected) {
        const messageString = JSON.stringify(messageObject);
        socket.emit("message", messageString);
    }
}

function disconnectSocketIO() {
    if (socket) socket.disconnect();
}

async function injectVideoDetector(tabId) {
    try {
        const frames = await chrome.webNavigation.getAllFrames({ tabId });
        for (const frame of frames) {
            if (
                frame.url &&
                !frame.url.startsWith("chrome://") &&
                !frame.url.startsWith("about:")
            ) {
                try {
                    await chrome.scripting.executeScript({
                        target: { tabId: tabId, frameIds: [frame.frameId] },
                        files: ["video_detector.js"],
                    });
                } catch (e) {
                    console.log(
                        `Could not inject script into frame ${frame.frameId}: ${e.message}`
                    );
                }
            }
        }
    } catch (e) {
        console.error(`Error injecting script into tab ${tabId}:`, e);
    }
}

async function handleTabUpdateOrActivation(tabId) {
    if (!tabId) return;
    currentActiveTabId = tabId;
    console.log(`Handling activation for tab ${tabId}`);
    await injectVideoDetector(tabId);
    setTimeout(() => {
        if (tabId === currentActiveTabId) {
            sendCommandToActiveTab({ type: "requestVideoState" });
        }
    }, 250);
}

async function handleTabDeactivation(tabId) {
    if (!tabId || !videoStates.has(tabId)) return;
    console.log(`Deactivating tab ${tabId}`);
    sendCommandToTab(tabId, { type: "deactivate" });
}

chrome.tabs.onUpdated.addListener((tabId, changeInfo, tab) => {
    if (
        tab.active &&
        changeInfo.status === "complete" &&
        tab.url?.startsWith("http")
    ) {
        videoStates.delete(tabId);
        handleTabUpdateOrActivation(tabId);
    }
});

chrome.webNavigation.onHistoryStateUpdated.addListener((details) => {
    if (details.tabId === currentActiveTabId && details.url?.startsWith("http")) {
        handleTabUpdateOrActivation(details.tabId);
    }
});

chrome.tabs.onActivated.addListener((activeInfo) => {
    const previousTabId = currentActiveTabId;
    const newTabId = activeInfo.tabId;
    handleTabDeactivation(previousTabId);
    currentActiveTabId = newTabId;
    chrome.tabs.get(newTabId, (tab) => {
        if (tab && tab.url?.startsWith("http")) {
            handleTabUpdateOrActivation(newTabId);
            setTimeout(() => {
                if (currentActiveTabId !== newTabId) return;
                const frames = videoStates.get(newTabId);
                const hasVideo =
                    frames && Object.values(frames).some((f) => f.hasVideo);
                if (!hasVideo) {
                    sendMessageToSocketIO({ event: "video_absent" });
                }
            }, 750);
        } else {
            videoStates.delete(newTabId);
            sendMessageToSocketIO({ event: "video_absent" });
        }
    });
});

chrome.tabs.onRemoved.addListener((tabId) => {
    videoStates.delete(tabId);
    if (tabId === currentActiveTabId) {
        currentActiveTabId = null;
        sendMessageToSocketIO({ event: "video_absent" });
    }
});

chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
    if (request.type === "connect") connectSocketIO(request.ip);
    else if (request.type === "disconnect") disconnectSocketIO();
    else if (request.type === "getStatus")
        sendResponse({ isConnected: isConnected, currentIp: currentIp });
    else if (request.type === "videoStatusUpdate") {
        const tabId = sender.tab.id;
        const frameId = sender.frameId;
        const { payload } = request;
        if (!videoStates.has(tabId)) videoStates.set(tabId, {});
        videoStates.get(tabId)[frameId] = { hasVideo: payload.hasVideo };
        if (tabId !== currentActiveTabId) return true;
        if (payload.hasVideo) {
            sendMessageToSocketIO({ event: "video_state_update", ...payload });
        } else {
            const frames = videoStates.get(currentActiveTabId) || {};
            const isAnyVideoStillPresent = Object.values(frames).some(
                (f) => f.hasVideo
            );
            if (!isAnyVideoStillPresent) {
                sendMessageToSocketIO({ event: "video_absent" });
            }
        }
    } else if (request.type === "subtitleClicked") {
        if (isConnected) {
            console.log(
                "Relaying subtitle click to Flutter server:",
                request.payload
            );
            sendMessageToSocketIO({
                event: "subtitle_clicked",
                ...request.payload,
            });
        }
    }
    sendResponse({ status: "ok" });
    return true;
});

async function sendCommandToTab(tabId, message) {
    if (!tabId) return;
    try {
        const allFrames = await chrome.webNavigation.getAllFrames({ tabId: tabId });
        for (const frame of allFrames) {
            if (frame.url && !frame.url.startsWith("chrome://")) {
                chrome.tabs
                    .sendMessage(tabId, message, { frameId: frame.frameId })
                    .catch(() => { });
            }
        }
    } catch (e) {
        console.log(`Could not send command to tab ${tabId}:`, e.message);
    }
}

async function sendCommandToActiveTab(message) {
    await sendCommandToTab(currentActiveTabId, message);
}

function sendControlCommandToActiveTabVideos(command, time = null) {
    sendCommandToActiveTab({ type: "controlVideo", command, time });
}

function sendSubtitleToActiveTabVideos(channel, text) {
    sendCommandToActiveTab({ type: "showSubtitle", channel, text });
}

function clearSubtitleInActiveTabVideos(channel) {
    sendCommandToActiveTab({ type: "clearSubtitle", channel });
}

function sendStyleUpdateToActiveTabVideos(setting, value) {
    const payload = { setting: setting, value: value };
    switch (setting) {
        case "bottomHeight":
            payload.setting = "bottomPositionPercent";
            break;
        case "topHeight":
            payload.setting = "topPositionPercent";
            break;
        case "backgroundOpacity":
            payload.setting = "backgroundOpacity";
            break;
        case "backgroundHeight":
            payload.setting = "backgroundPaddingV";
            break;
    }
    sendCommandToActiveTab({ type: "updateStyle", ...payload });
}

function sendTimeOffsetToActiveTab(value) {
    sendCommandToActiveTab({ type: "updateTimeOffset", value: value });
}
