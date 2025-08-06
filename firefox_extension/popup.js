// popup.js
document.addEventListener('DOMContentLoaded', () => {
    const ipInput = document.getElementById('ip-input');
    const connectBtn = document.getElementById('connect-btn');
    const disconnectBtn = document.getElementById('disconnect-btn');
    const statusText = document.getElementById('status-text');
    const statusIndicator = document.getElementById('status-indicator');
    const statusIp = document.getElementById('status-ip');
    const connectForm = document.getElementById('connect-form');

    connectBtn.addEventListener('click', () => {
        const ip = ipInput.value.trim();
        if (ip) {
            statusText.textContent = `Connecting...`;
            statusIndicator.className = 'connecting';
            statusIp.classList.add('status-ip-hidden');
            chrome.runtime.sendMessage({ type: "connect", ip: ip });
        } else {
            statusText.textContent = 'Please enter an IP address.';
        }
    });

    disconnectBtn.addEventListener('click', () => {
        chrome.runtime.sendMessage({ type: "disconnect" });
    });

    chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
        if (request.type === 'connected') {
            updateUI(true, request.ip);
        } else if (request.type === 'disconnected') {
            updateUI(false);
        }
    });

    function updateUI(connected, ip = '') {
        if (connected) {
            statusText.textContent = 'Connected';
            statusIndicator.className = 'connected';
            statusIp.textContent = `at ${ip}`;
            statusIp.classList.remove('status-ip-hidden');
            
            connectForm.hidden = true;
            disconnectBtn.hidden = false;
        } else {
            statusText.textContent = 'Not Connected';
            statusIndicator.className = 'disconnected';
            statusIp.classList.add('status-ip-hidden');

            connectForm.hidden = false;
            disconnectBtn.hidden = true;
        }
    }

    chrome.runtime.sendMessage({ type: "getStatus" }, (response) => {
        if (response) {
            updateUI(response.isConnected, response.currentIp);
            if(response.currentIp) {
                ipInput.value = response.currentIp;
            }
        }
    });
});