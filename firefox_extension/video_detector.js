// video_detector.js

(() => {
    if (window.myVideoDetectorHasRun) {
        setTimeout(findAndMonitorVideo, 250);
        return;
    }
    window.myVideoDetectorHasRun = true;

    let detectedVideo = null;
    let subtitleOverlayTopDiv = null;
    let subtitleOverlayBottomDiv = null;
    let timeUpdateIntervalId = null;
    const SCRIPT_ID_BASE = `sub-ext-${Math.random()
        .toString(36)
        .substring(2, 9)}`;
    let timeOffset = 0.0;

    // Default and current style settings
    let styleSettings = {
        bottomPositionPercent: 10, // Default position from bottom edge
        topPositionPercent: 10, // Default position from top edge
        backgroundOpacity: 0.2, // Default background opacity
        backgroundPaddingV: 10, // Default vertical padding in px
        backgroundPaddingH: 10, // Default horizontal padding in px
    };

    function findAndMonitorVideo() {
        const videos = Array.from(document.querySelectorAll("video")).filter(
            (v) => v.readyState > 0 && v.offsetHeight > 50 && v.offsetWidth > 50
        );

        if (videos.length === 0) {
            if (detectedVideo) {
                cleanupEventListeners();
                detectedVideo = null;
                sendVideoStatusUpdate({ hasVideo: false });
            }
            return;
        }

        const mainVideo = videos.sort(
            (a, b) => b.offsetWidth * b.offsetHeight - a.offsetWidth * a.offsetHeight
        )[0];

        if (mainVideo === detectedVideo) return;

        cleanupEventListeners();
        detectedVideo = mainVideo;

        detectedVideo.addEventListener("play", handleVideoEvent);
        detectedVideo.addEventListener("pause", handleVideoEvent);
        detectedVideo.addEventListener("ended", handleVideoEvent);
        detectedVideo.addEventListener("timeupdate", handleVideoEvent);
        detectedVideo.addEventListener("seeked", handleVideoEvent);

        createSubtitleOverlays();
        startSendingTimeUpdates();
        handleVideoEvent();
    }

    function handleVideoEvent() {
        if (!detectedVideo) return;
        sendVideoStatusUpdate({
            hasVideo: true,
            isPlaying: !detectedVideo.paused,
            currentTime: detectedVideo.currentTime,
            duration: detectedVideo.duration,
            videoUrl: detectedVideo.currentSrc,
            timeOffset: timeOffset,
            ...styleSettings,
        });
        requestAnimationFrame(updateSubtitleOverlayPositions);
    }

    function sendVideoStatusUpdate(payload) {
        chrome.runtime.sendMessage({ type: "videoStatusUpdate", payload });
    }

    // --- Subtitle Overlay Logic ---
    function createSubtitleOverlays() {
        const createSingleOverlay = (id, channel) => {
            if (document.getElementById(id)) return document.getElementById(id);

            const div = document.createElement("div");
            div.id = id;
            document.body.appendChild(div);

            Object.assign(div.style, {
                position: "fixed",
                zIndex: "2147483647",
                textAlign: "center",
                color: "white",
                fontSize: "24px",
                fontWeight: "bold",
                textShadow: "2px 2px 4px rgba(0,0,0,0.8)",
                pointerEvents: "none",
                opacity: "0",
                transition:
                    "opacity 0.2s ease, bottom 0.1s ease, left 0.1s ease, top 0.1s ease, font-size 0.1s ease",
                boxSizing: "border-box",
                whiteSpace: "pre-line",
            });

            div.addEventListener("click", () => {
                if (div.style.opacity === "1") {
                    console.log(`Subtitle clicked on channel: ${channel}`);
                    chrome.runtime.sendMessage({
                        type: "subtitleClicked",
                        payload: { channel: channel },
                    });
                }
            });

            return div;
        };

        if (!subtitleOverlayTopDiv) {
            subtitleOverlayTopDiv = createSingleOverlay(
                `${SCRIPT_ID_BASE}-top`,
                "top"
            );
        }
        if (!subtitleOverlayBottomDiv) {
            subtitleOverlayBottomDiv = createSingleOverlay(
                `${SCRIPT_ID_BASE}-bottom`,
                "bottom"
            );
        }

        applyAllStyles();
    }

    function updateSubtitleOverlayPositions() {
        const overlays = [subtitleOverlayTopDiv, subtitleOverlayBottomDiv];
        if (
            !overlays.every((o) => o) ||
            !detectedVideo ||
            !document.body.contains(detectedVideo)
        ) {
            overlays.forEach((o) => {
                if (o) o.style.opacity = "0";
            });
            return;
        }

        const videoRect = detectedVideo.getBoundingClientRect();
        if (videoRect.width < 10 || videoRect.height < 10) {
            overlays.forEach((o) => (o.style.opacity = "0"));
            return;
        }

        const fullscreenElement =
            document.fullscreenElement || document.webkitFullscreenElement;
        const isFullscreen =
            !!fullscreenElement && fullscreenElement.contains(detectedVideo);

        const newFontSize = Math.max(18, Math.min(videoRect.height * 0.045, 60));

        const updatePosition = (div, isTopChannel) => {
            if (!div) return;
            const parent = isFullscreen ? fullscreenElement : document.body;
            if (div.parentNode !== parent) {
                parent.appendChild(div);
            }

            div.style.position = isFullscreen ? "absolute" : "fixed";
            div.style.width = `${videoRect.width}px`;
            div.style.left = `${videoRect.left}px`;
            div.style.fontSize = `${newFontSize}px`;

            if (isTopChannel) {
                const topOffset =
                    videoRect.height * (styleSettings.topPositionPercent / 100);
                div.style.bottom = "auto";
                div.style.top = isFullscreen
                    ? `${topOffset}px`
                    : `${videoRect.top + topOffset}px`;
            } else {
                const bottomOffset =
                    videoRect.height * (styleSettings.bottomPositionPercent / 100);
                div.style.top = "auto";
                div.style.bottom = isFullscreen
                    ? `${bottomOffset}px`
                    : `${window.innerHeight - videoRect.bottom + bottomOffset}px`;
            }
        };

        updatePosition(subtitleOverlayTopDiv, true);
        updatePosition(subtitleOverlayBottomDiv, false);
    }

    function displaySubtitle(text, channel) {
        const targetDiv =
            channel === "top" ? subtitleOverlayTopDiv : subtitleOverlayBottomDiv;
        if (targetDiv) {
            targetDiv.textContent = text;
            targetDiv.style.opacity = text.trim() !== "" ? "1" : "0";
            targetDiv.style.pointerEvents = text.trim() !== "" ? 'auto' : 'none';
            requestAnimationFrame(updateSubtitleOverlayPositions);
        }
    }

    // --- Style Update Logic ---
    function updateStyle(setting, value) {
        if (styleSettings.hasOwnProperty(setting)) {
            styleSettings[setting] = parseFloat(value);
            applyAllStyles();
        }
    }

    function applyAllStyles() {
        const overlays = [subtitleOverlayTopDiv, subtitleOverlayBottomDiv];
        overlays.forEach((div) => {
            if (div) {
                div.style.backgroundColor = `rgba(0, 0, 0, ${styleSettings.backgroundOpacity})`;
                div.style.padding = `${styleSettings.backgroundPaddingV}px ${styleSettings.backgroundPaddingH}px`;
            }
        });
        requestAnimationFrame(updateSubtitleOverlayPositions);
    }

    // --- Data Sending & Cleanup ---
    function startSendingTimeUpdates() {
        stopSendingTimeUpdates();
        timeUpdateIntervalId = setInterval(handleVideoEvent, 1000);
    }

    function stopSendingTimeUpdates() {
        if (timeUpdateIntervalId) clearInterval(timeUpdateIntervalId);
        timeUpdateIntervalId = null;
    }

    function cleanupEventListeners() {
        if (detectedVideo) {
            detectedVideo.removeEventListener("play", handleVideoEvent);
            detectedVideo.removeEventListener("pause", handleVideoEvent);
            detectedVideo.removeEventListener("ended", handleVideoEvent);
            detectedVideo.removeEventListener("timeupdate", handleVideoEvent);
            detectedVideo.removeEventListener("seeked", handleVideoEvent);
        }
        stopSendingTimeUpdates();
    }

    function triggerNextVideo() {
        document.dispatchEvent(new KeyboardEvent('keydown', {
            key: 'N',
            keyCode: 78,
            code: 'KeyN',
            which: 78,
            shiftKey: true,
            bubbles: true,
            cancelable: true
        }));
    }


    // --- Message Listener from background.js ---
    chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
        switch (request.type) {
            case "controlVideo":
                if (!detectedVideo) return;
                if (request.command === "play") detectedVideo.play();
                else if (request.command === "pause") detectedVideo.pause();
                else if (request.command === "seek") {
                    detectedVideo.currentTime = request.time;
                }
                else if (request.command === 'next') triggerNextVideo();
                break;
            case "showSubtitle":
                displaySubtitle(request.text, request.channel);
                break;
            case "clearSubtitle":
                displaySubtitle("", request.channel);
                break;
            case "updateStyle":
                updateStyle(request.setting, request.value);
                break;
            case 'updateTimeOffset':
                timeOffset = parseFloat(request.value) || 0.0;
                console.log(`Time offset updated to: ${timeOffset}`);
                break;
            case "deactivate":
                if (subtitleOverlayTopDiv) subtitleOverlayTopDiv.style.opacity = "0";
                if (subtitleOverlayBottomDiv)
                    subtitleOverlayBottomDiv.style.opacity = "0";
                break;
            case "requestVideoState":
                handleVideoEvent();
                break;
        }
        sendResponse({ status: "ok" });
        return true;
    });

    // --- Initial Run and Listeners ---
    setTimeout(findAndMonitorVideo, 500);
    setInterval(findAndMonitorVideo, 2000);

    document.addEventListener("fullscreenchange", () =>
        requestAnimationFrame(updateSubtitleOverlayPositions)
    );
    document.addEventListener("webkitfullscreenchange", () =>
        requestAnimationFrame(updateSubtitleOverlayPositions)
    );
})();
