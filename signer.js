const { arrayify } = require("@ethersproject/bytes");
// signer.js
// Node.js script สำหรับ sign ข้อมูล mint ด้วย ethers.js
// ใช้: node signer.js <userAddress> <amount> <nonce> <contractAddress> <mnemonic>

const { ethers } = require("ethers");
const { BigNumber } = require("@ethersproject/bignumber");
const { HDNode } = require("@ethersproject/hdnode");
const { pack } = require("@ethersproject/solidity");
const { keccak256 } = require("@ethersproject/keccak256");

async function main() {
  const [,, userAddress, amount, nonce, contractAddress, ...mnemonicParts] = process.argv;
  if (!userAddress || !amount || !nonce || !contractAddress || mnemonicParts.length === 0) {
    console.error("Usage: node signer.js <userAddress> <amount> <nonce> <contractAddress> <mnemonic>");
    process.exit(1);
  }
  const mnemonic = mnemonicParts.join(' ');
  // DEBUG: แสดง address หลาย index (0-10) จาก mnemonic
  const hdroot = HDNode.fromMnemonic(mnemonic);
  for (let i = 0; i < 10; i++) {
    const child = hdroot.derivePath(`m/44'/60'/0'/0/${i}`);
    console.error(`address[${i}]:`, new ethers.Wallet(child.privateKey).address);
  }
  // สร้าง wallet จาก index 0 (default)
  const hdnode = hdroot.derivePath(`m/44'/60'/0'/0/0`);
  const wallet = new ethers.Wallet(hdnode.privateKey);
  console.error("signer wallet:", wallet.address);
  // message = keccak256(abi.encodePacked(user, amount, nonce, contract))
  const userAddr = userAddress.toLowerCase();
  const contractAddr = contractAddress.toLowerCase();
  const packed = pack(
    ["address", "uint256", "uint256", "address"],
    [userAddr, BigNumber.from(amount), BigNumber.from(nonce), contractAddr]
  );
  const messageHash = keccak256(packed);
  console.error("signer.js debug:");
  console.error("user:", userAddr);
  console.error("amount:", Number(amount));
  console.error("nonce:", Number(nonce));
  console.error("contract:", contractAddr);
  console.error("packed:", packed);
  console.error("messageHash:", messageHash);
  // EIP-191: signMessage (ethers v5/v6) จะทำการ hash แบบ "\\x19Ethereum Signed Message:\\n32" ให้อัตโนมัติ
  const signature = await wallet.signMessage(arrayify(messageHash));
  console.error("signature:", signature);
  // output signature only for backend
  process.stdout.write(signature);
}

main();
