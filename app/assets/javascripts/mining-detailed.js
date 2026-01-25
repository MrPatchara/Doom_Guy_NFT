// Mining Dashboard JavaScript with Detailed Parameters
let miningWorker = null;
let isMining = false;
let currentBlock = 0;
let totalCoins = 0;
let minedBlocks = [];
let miningStartTime = 0;

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
  loadStats();
  setupMiningControls();
  initializeBlockHeader();
});

function initializeBlockHeader() {
  // Initialize block header display
  const difficulty = parseInt(document.getElementById('difficulty')?.textContent) || 4;
  updateBlockHeader(generatePreviousHash(), difficulty, 0);
}

function updateBlockHeader(prevHash, difficulty, nonce) {
  // Version
  updateElement('block-version', '1');
  
  // Previous Block Hash
  updateElement('prev-hash', prevHash);
  
  // Merkle Root (simulated)
  const merkleRoot = calculateMerkleRoot(currentBlock + 1);
  updateElement('merkle-root', merkleRoot);
  
  // Timestamp
  const timestamp = Math.floor(Date.now() / 1000);
  updateElement('block-timestamp', `${timestamp} (${new Date().toLocaleString()})`);
  
  // Difficulty Target (Bits) - Bitcoin-like compact format
  const bits = calculateCompactTarget(difficulty);
  updateElement('difficulty-bits', bits);
  
  // Target Hash
  const targetHash = '0'.repeat(difficulty) + 'f'.repeat(64 - difficulty);
  updateElement('target-hash', targetHash);
  
  // Nonce
  updateElement('nonce-value', numberWithCommas(nonce));
}

function calculateMerkleRoot(blockNumber) {
  // Simulated merkle root calculation
  const data = `transactions_block_${blockNumber}_${Date.now()}`;
  return simpleHash(data).substring(0, 64);
}

function calculateCompactTarget(difficulty) {
  // Bitcoin-like compact format (bits)
  const exponent = 64 - difficulty;
  const mantissa = (0xFFFFFF >> (24 - Math.min(24, exponent * 4))).toString(16).padStart(6, '0');
  return `0x${exponent.toString(16).padStart(2, '0')}${mantissa}`;
}

function simpleHash(str) {
  let hash = 0;
  for (let i = 0; i < str.length; i++) {
    const char = str.charCodeAt(i);
    hash = ((hash << 5) - hash) + char;
    hash = hash & hash;
  }
  return Math.abs(hash).toString(16).padStart(16, '0');
}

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
  miningStartTime = Date.now();
  toggleMiningButtons(true);
  updateMiningStatus('mining', 'Mining...');
  addLog('info', '🚀 Starting POW mining operation...');
  
  // Get current difficulty
  const difficulty = parseInt(document.getElementById('difficulty').textContent) || 4;
  
  // Create block data
  const blockData = {
    version: 1,
    previousHash: generatePreviousHash(),
    timestamp: Date.now(),
    data: `Block ${currentBlock + 1} mined`,
    blockNumber: currentBlock + 1
  };
  
  // Update block header display
  updateBlockHeader(blockData.previousHash, difficulty, 0);
  
  // Log detailed mining parameters
  addLog('info', `📋 Block Header:`);
  addLog('info', `   - Block #${blockData.blockNumber}`);
  addLog('info', `   - Difficulty: ${difficulty} (${Math.pow(16, difficulty).toLocaleString()} possible hashes)`);
  addLog('info', `   - Target: ${'0'.repeat(difficulty)}...`);
  addLog('info', `   - Prev Hash: ${blockData.previousHash.substring(0, 16)}...`);
  
  // Start Web Worker
  if (window.Worker) {
    miningWorker = new Worker('/mining-worker.js');
    
    miningWorker.onmessage = function(e) {
      handleWorkerMessage(e.data, blockData, difficulty);
    };
    
    miningWorker.onerror = function(error) {
      console.error('Worker error:', error);
      addLog('error', `❌ Worker error: ${error.message}`);
      stopMining();
    };
    
    // Start mining in worker
    miningWorker.postMessage({
      type: 'START_MINING',
      data: { blockData, difficulty }
    });
    
    addLog('success', `⛏️ Mining started with SHA-256 algorithm...`);
  } else {
    addLog('error', '❌ Web Workers not supported in this browser');
    stopMining();
  }
}

function stopMining() {
  if (!isMining) return;
  
  isMining = false;
  toggleMiningButtons(false);
  updateMiningStatus('idle', 'Idle');
  addLog('warning', '⏸️ Mining stopped by user');
  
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
      handleMiningProgress(data, blockData, difficulty);
      break;
      
    case 'BLOCK_FOUND':
      onBlockFound(data, blockData, difficulty);
      break;
      
    case 'ERROR':
      addLog('error', `❌ Mining error: ${data.message}`);
      stopMining();
      break;
  }
}

function handleMiningProgress(data, blockData, difficulty) {
  // Update progress bar
  const expectedAttempts = Math.pow(16, difficulty);
  const progress = Math.min((data.nonce / expectedAttempts) * 100, 99);
  updateProgress(progress);
  
  // Update nonce and attempts
  updateElement('current-nonce', `Nonce: ${numberWithCommas(data.nonce)}`);
  updateElement('hash-attempts', `Attempts: ${numberWithCommas(data.attempts)}`);
  updateElement('nonce-value', numberWithCommas(data.nonce));
  
  // Update current hash
  const currentHash = data.lastHash || 'Computing...';
  updateElement('current-hash', currentHash + '...');
  
  // Update hashrate
  const hashrate = parseFloat(data.hashrate) || 0;
  updateElement('hashrate', numberWithCommas(hashrate));
  updateElement('hashrate-detail', `${numberWithCommas(hashrate.toFixed(2))} H/s`);
  
  // Calculate and update statistics
  const avgTimePerHash = hashrate > 0 ? (1000 / hashrate).toFixed(2) : '--';
  updateElement('avg-time-hash', `${avgTimePerHash} ms`);
  
  // Estimate time to find block
  const remainingAttempts = expectedAttempts - data.nonce;
  const estSeconds = hashrate > 0 ? remainingAttempts / hashrate : 0;
  updateElement('est-time-block', formatTime(estSeconds));
  
  // Update total attempts
  updateElement('total-attempts-detail', numberWithCommas(data.attempts));
  
  // Hash comparison
  const target = '0'.repeat(difficulty);
  const hashStart = currentHash.substring(0, difficulty);
  const comparison = hashStart < target ? '✅ Below Target' : '❌ Above Target';
  updateElement('hash-comparison', comparison);
}

function onBlockFound(miningResult, blockData, difficulty) {
  updateProgress(100);
  updateMiningStatus('success', 'Block Found! 🎉');
  
  const reward = calculateReward(difficulty);
  const miningTime = ((Date.now() - miningStartTime) / 1000).toFixed(2);
  
  // Update final hash
  updateElement('current-hash', miningResult.hash);
  updateElement('hash-comparison', '✅ Valid Block!');
  
  addLog('success', `🎉 BLOCK FOUND!`);
  addLog('success', `   - Block Hash: ${miningResult.hash.substring(0, 32)}...`);
  addLog('success', `   - Nonce Found: ${numberWithCommas(miningResult.nonce)}`);
  addLog('success', `   - Total Attempts: ${numberWithCommas(miningResult.attempts)}`);
  addLog('success', `   - Mining Time: ${miningTime}s`);
  addLog('success', `   - Average Hashrate: ${miningResult.hashrate} H/s`);
  addLog('success', `   - Reward: ${reward} DOE`);
  
  // Submit block to server
  submitBlock(miningResult, blockData, difficulty, reward);
}

async function submitBlock(miningResult, blockData, difficulty, reward) {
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
      totalCoins += parseFloat(reward);
      
      // Update UI
      updateElement('blocks-mined', currentBlock);
      updateElement('coins-earned', numberWithCommas(totalCoins.toFixed(2)));
      
      // Add to recent blocks table
      addBlockToTable(result.block_number, miningResult.hash, reward, difficulty, miningResult.time);
      
      addLog('success', `💰 Block #${result.block_number} added to blockchain`);
      addLog('success', `💵 Reward credited: ${reward} DOE (Total: ${totalCoins.toFixed(2)} DOE)`);
      
      // Store block in history
      minedBlocks.push({
        number: result.block_number,
        hash: miningResult.hash,
        reward: reward
      });
      
      // Continue mining next block automatically
      setTimeout(() => {
        if (isMining) {
          addLog('info', `🔄 Starting next block mining...`);
          stopMining();
          setTimeout(startMining, 1000);
        }
      }, 3000);
    } else {
      addLog('error', '❌ Failed to submit block to server');
    }
  } catch (error) {
    console.error('Error submitting block:', error);
    addLog('error', '❌ Error submitting block to server');
  }
}

function addBlockToTable(blockNumber, hash, reward, difficulty, time) {
  const tbody = document.getElementById('recent-blocks');
  
  // Remove empty state if present
  if (tbody.querySelector('.empty-state')) {
    tbody.innerHTML = '';
  }
  
  const row = document.createElement('tr');
  row.innerHTML = `
    <td><strong>#${blockNumber}</strong></td>
    <td><code title="${hash}">${hash.substring(0, 20)}...${hash.substring(hash.length - 10)}</code></td>
    <td><strong>${reward} DOE</strong></td>
    <td>${difficulty} (${'0'.repeat(difficulty)}...)</td>
    <td>${time}s @ ${new Date().toLocaleTimeString()}</td>
  `;
  
  // Add to beginning of table
  tbody.insertBefore(row, tbody.firstChild);
  
  // Keep only last 10 blocks
  while (tbody.children.length > 10) {
    tbody.removeChild(tbody.lastChild);
  }
  
  // Highlight animation
  row.style.animation = 'highlightRow 1.5s ease-out';
}

function calculateReward(difficulty) {
  // Base reward increases exponentially with difficulty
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
  
  // Keep only last 100 logs
  while (logContainer.children.length > 100) {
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

function formatTime(seconds) {
  if (seconds === 0 || !isFinite(seconds)) return '--';
  if (seconds < 60) return `${Math.round(seconds)}s`;
  if (seconds < 3600) return `${Math.floor(seconds / 60)}m ${Math.round(seconds % 60)}s`;
  return `${Math.floor(seconds / 3600)}h ${Math.floor((seconds % 3600) / 60)}m`;
}

function generatePreviousHash() {
  if (minedBlocks.length > 0) {
    return minedBlocks[minedBlocks.length - 1].hash;
  }
  return '0'.repeat(64); // Genesis block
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
