// POW Mining Worker - Runs in background thread with REAL SHA-256
self.addEventListener('message', function(e) {
  const { type, data } = e.data;
  
  if (type === 'START_MINING') {
    startMining(data);
  } else if (type === 'BENCHMARK') {
    startBenchmark(data);
  } else if (type === 'STOP_MINING') {
    self.close();
  }
});

async function startMining(config) {
  const { blockData, difficulty } = config;
  const target = '0'.repeat(difficulty);
  let nonce = 0;
  const startTime = Date.now();
  
  // Mining loop
  while (true) {
    const hash = await calculateHash(blockData, nonce);
    
    // Report progress every 500 attempts (reduced for real POW)
    if (nonce % 500 === 0) {
      const elapsed = (Date.now() - startTime) / 1000;
      const hashrate = elapsed > 0 ? nonce / elapsed : 0;
      
      self.postMessage({
        type: 'PROGRESS',
        data: {
          nonce: nonce,
          attempts: nonce,
          hashrate: hashrate.toFixed(2),
          lastHash: hash.substring(0, 16)
        }
      });
    }
    
    // Check if hash meets difficulty (real POW validation)
    if (hash.startsWith(target)) {
      const elapsed = (Date.now() - startTime) / 1000;
      const hashrate = elapsed > 0 ? nonce / elapsed : 0;
      
      self.postMessage({
        type: 'BLOCK_FOUND',
        data: {
          hash: hash,
          nonce: nonce,
          attempts: nonce,
          time: elapsed.toFixed(2),
          hashrate: hashrate.toFixed(2),
          difficulty: difficulty
        }
      });
      
      break;
    }
    
    nonce++;
    
    // Safety limit (can be removed for production)
    if (nonce > 50000000) {
      self.postMessage({
        type: 'ERROR',
        data: { message: 'Max attempts reached (50M). Consider lowering difficulty.' }
      });
      break;
    }
  }
}

async function calculateHash(blockData, nonce) {
  const data = `${blockData.previousHash}-${blockData.timestamp}-${blockData.data}-${nonce}`;
  return await sha256(data);
}

// REAL SHA-256 implementation using Web Crypto API
async function sha256(message) {
  // Encode the message as UTF-8
  const msgBuffer = new TextEncoder().encode(message);
  
  // Hash the message using SHA-256
  const hashBuffer = await crypto.subtle.digest('SHA-256', msgBuffer);
  
  // Convert buffer to hex string
  const hashArray = Array.from(new Uint8Array(hashBuffer));
  const hashHex = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
  
  return hashHex;
}

// Benchmark hashrate for a given duration
async function startBenchmark(config) {
  const { durationMs = 1500 } = config || {};
  const start = Date.now();
  let nonce = 0;
  const payload = `${Math.random()}-${Date.now()}-benchmark`;
  
  while (Date.now() - start < durationMs) {
    await sha256(`${payload}-${nonce}`);
    nonce++;
  }
  const elapsed = (Date.now() - start) / 1000;
  const hashrate = elapsed > 0 ? nonce / elapsed : 0;
  
  self.postMessage({
    type: 'BENCHMARK_DONE',
    data: {
      hashrate: hashrate.toFixed(2),
      attempts: nonce,
      time: elapsed.toFixed(2)
    }
  });
}
