// Mining Dashboard JavaScript
let miningWorker = null;
let isMining = false;
let currentBlock = 0;
let totalCoins = 0;
let minedBlocks = [];

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
  loadStats();
  setupMiningControls();
});

function setupMiningControls() {
  const startBtn = document.getElementById('start-mining-btn');
  const stopBtn = document.getElementById('stop-mining-btn');
  
  if (startBtn) {
    startBtn.addEventListener('click', startMining);
  }
  
  if (stopBtn) {
    stopBtn.addEventListener('click', stopMining);
  }
}

async function loadStats() {
  try {
    const response = await fetch('/dashboard/mining_stats');
    const data = await response.json();
    
    updateStats(data);
  } catch (error) {
    console.error('Error loading stats:', error);
  }
}

function updateStats(stats) {
  updateElement('blocks-mined', stats.total_blocks_mined || 0);
  updateElement('coins-earned', numberWithCommas(stats.total_coins_earned || 0));
  updateElement('hashrate', numberWithCommas(stats.current_hashrate || 0));
  updateElement('difficulty', stats.mining_difficulty || 4);
  
  currentBlock = stats.total_blocks_mined || 0;
  totalCoins = stats.total_coins_earned || 0;
}

function startMining() {
  if (isMining) return;
  
  isMining = true;
  toggleMiningButtons(true);
  updateMiningStatus('mining', 'Mining...');
  addLog('info', 'Starting mining operation...');
  
  // Get current difficulty
  const difficulty = parseInt(document.getElementById('difficulty').textContent) || 4;
  
  // Create block data
  const blockData = {
    previousHash: generatePreviousHash(),
    timestamp: Date.now(),
    data: `Block ${currentBlock + 1} mined by ${getCurrentWallet()}`,
    blockNumber: currentBlock + 1
  };
  
  // Start Web Worker
  if (window.Worker) {
    miningWorker = new Worker('/mining-worker.js');
    
    miningWorker.onmessage = function(e) {
      handleWorkerMessage(e.data, blockData, difficulty);
    };
    
    miningWorker.onerror = function(error) {
      console.error('Worker error:', error);
      addLog('error', `Worker error: ${error.message}`);
      stopMining();
    };
    
    // Start mining in worker
    miningWorker.postMessage({
      type: 'START_MINING',
      data: { blockData, difficulty }
    });
    
    addLog('success', `Mining block ${blockData.blockNumber} with difficulty ${difficulty}...`);
  } else {
    addLog('error', 'Web Workers not supported in this browser');
    stopMining();
  }
}

function stopMining() {
  if (!isMining) return;
  
  isMining = false;
  toggleMiningButtons(false);
  updateMiningStatus('idle', 'Idle');
  addLog('warning', 'Mining stopped');
  
  if (miningWorker) {
    miningWorker.terminate();
    miningWorker = null;
  }
  
  // Reset progress
  updateProgress(0);
  updateElement('current-nonce', 'Nonce: 0');
  updateElement('hash-attempts', 'Attempts: 0');
}

function handleWorkerMessage(message, blockData, difficulty) {
  const { type, data } = message;
  
  switch (type) {
    case 'PROGRESS':
      updateProgress(Math.min((data.nonce / 100000) * 100, 99));
      updateElement('current-nonce', `Nonce: ${numberWithCommas(data.nonce)}`);
      updateElement('hash-attempts', `Attempts: ${numberWithCommas(data.attempts)}`);
      updateElement('hashrate', numberWithCommas(data.hashrate));
      break;
      
    case 'BLOCK_FOUND':
      onBlockFound(data, blockData, difficulty);
      break;
      
    case 'ERROR':
      addLog('error', `Mining error: ${data.message}`);
      stopMining();
      break;
  }
}

async function onBlockFound(miningResult, blockData, difficulty) {
  updateProgress(100);
  updateMiningStatus('success', 'Block Found!');
  
  const reward = calculateReward(difficulty);
  
  addLog('success', `🎉 Block found! Hash: ${miningResult.hash.substring(0, 16)}...`);
    addLog('info', `Nonce: ${numberWithCommas(miningResult.nonce)}, Time: ${miningResult.time}s, Reward: ${reward} DOOM`);
  
  // Submit block to server
  try {
    const response = await fetch('/dashboard/submit_block', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-CSRF-Token': document.querySelector('[name="csrf-token"]').content
      },
      body: JSON.stringify({
        block: {
          hash: miningResult.hash,
          nonce: miningResult.nonce,
          difficulty: difficulty,
          reward: reward,
          hashrate: miningResult.hashrate,
          time: miningResult.time,
          ...blockData
        }
      })
    });
    
    const result = await response.json();
    
    if (result.success) {
      currentBlock = result.block_number;
      totalCoins += reward;
      
      // Update UI
      updateElement('blocks-mined', currentBlock);
      updateElement('coins-earned', numberWithCommas(totalCoins.toFixed(2)));
      
      // Add to recent blocks table
      addBlockToTable(result.block_number, miningResult.hash, reward, difficulty);
      
      addLog('success', `💰 Reward added: ${reward} DOOM. Total: ${totalCoins.toFixed(2)} DOOM`);
      
      // Continue mining next block
      setTimeout(() => {
        if (isMining) {
          stopMining();
          setTimeout(startMining, 500);
        }
      }, 2000);
    } else {
      addLog('error', 'Failed to submit block');
    }
  } catch (error) {
    console.error('Error submitting block:', error);
    addLog('error', 'Error submitting block');
  }
}

function addBlockToTable(blockNumber, hash, reward, difficulty) {
  const tbody = document.getElementById('recent-blocks');
  
  // Remove empty state if present
  if (tbody.querySelector('.empty-state')) {
    tbody.innerHTML = '';
  }
  
  const row = document.createElement('tr');
  row.innerHTML = `
    <td><strong>#${blockNumber}</strong></td>
    <td><code>${hash.substring(0, 20)}...${hash.substring(hash.length - 10)}</code></td>
    <td><strong>${reward} DOOM</strong></td>
    <td>${difficulty}</td>
    <td>${new Date().toLocaleTimeString()}</td>
  `;
  
  // Add to beginning of table
  tbody.insertBefore(row, tbody.firstChild);
  
  // Keep only last 10 blocks
  while (tbody.children.length > 10) {
    tbody.removeChild(tbody.lastChild);
  }
  
  // Highlight animation
  row.style.animation = 'highlightRow 1s ease-out';
}

function calculateReward(difficulty) {
  // Base reward increases with difficulty
  const baseReward = 10;
  const difficultyMultiplier = Math.pow(1.5, difficulty - 1);
  return (baseReward * difficultyMultiplier).toFixed(2);
}

function toggleMiningButtons(mining) {
  const startBtn = document.getElementById('start-mining-btn');
  const stopBtn = document.getElementById('stop-mining-btn');
  
  if (startBtn && stopBtn) {
    if (mining) {
      startBtn.style.display = 'none';
      stopBtn.style.display = 'inline-flex';
    } else {
      startBtn.style.display = 'inline-flex';
      stopBtn.style.display = 'none';
    }
  }
}

function updateMiningStatus(status, text) {
  const statusElement = document.getElementById('mining-status');
  if (statusElement) {
    const dot = statusElement.querySelector('.status-dot');
    const textSpan = statusElement.querySelector('.status-text');
    
    if (dot) {
      dot.className = `status-dot status-${status}`;
    }
    if (textSpan) {
      textSpan.textContent = text;
    }
  }
}

function updateProgress(percent) {
  const progressFill = document.getElementById('progress-fill');
  if (progressFill) {
    progressFill.style.width = `${percent}%`;
  }
}

function addLog(type, message) {
  const logContainer = document.getElementById('mining-log');
  if (!logContainer) return;
  
  const time = new Date().toLocaleTimeString();
  const logEntry = document.createElement('div');
  logEntry.className = `log-entry log-${type}`;
  logEntry.innerHTML = `
    <span class="log-time">${time}</span>
    <span class="log-message">${message}</span>
  `;
  
  // Remove first log if exists with waiting message
  const firstLog = logContainer.firstElementChild;
  if (firstLog && firstLog.textContent.includes('Waiting to start')) {
    logContainer.removeChild(firstLog);
  }
  
  logContainer.appendChild(logEntry);
  logContainer.scrollTop = logContainer.scrollHeight;
  
  // Keep only last 50 logs
  while (logContainer.children.length > 50) {
    logContainer.removeChild(logContainer.firstChild);
  }
}

function updateElement(id, value) {
  const element = document.getElementById(id);
  if (element) {
    element.textContent = value;
  }
}

function numberWithCommas(x) {
  return x.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
}

function generatePreviousHash() {
  if (minedBlocks.length > 0) {
    return minedBlocks[minedBlocks.length - 1].hash;
  }
  return '0'.repeat(64); // Genesis block
}

function getCurrentWallet() {
  const walletElement = document.querySelector('.wallet-address');
  return walletElement ? walletElement.textContent : 'anonymous';
}

// Add CSS animation
const style = document.createElement('style');
style.textContent = `
  @keyframes highlightRow {
    0% {
      background-color: #d4edda;
    }
    100% {
      background-color: transparent;
    }
  }
`;
document.head.appendChild(style);
