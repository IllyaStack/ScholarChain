# ScholarChain

An educational Web3 prototype for decentralized scholarship funding on Ethereum-compatible networks.

## Implemented in Solidity
- Accept donations and register sponsors.
- Submit scholarship applications with a name and IPFS reference string.
- Count sponsor votes.
- Allow the contract owner to reward an applicant.
- Query the contract balance.

## Architecture
- `contracts/ScholarshipFund.sol`: Solidity smart contract.
- `hardhat/`: Hardhat 3 development configuration.
- `frontend/client-app/`: React/Vite interface with ethers v6 and placeholder donation, application and applicant-list components.

## Status
Proof of concept, not a production-ready dApp. The supplied ABI JSON is empty, the contract address is a placeholder, wallet initialization is commented out and the three UI components are stubs. The Solidity file sits outside Hardhat's default project contract directory; configure the source path or move the file into `hardhat/contracts/` in a working copy.

## Development plan
Install a Node version supported by Hardhat 3 and the frontend. Run `npm ci` separately in `hardhat` and `frontend/client-app`. Complete the contract source configuration, compile and test locally, export the ABI, deploy to a local test network, configure the address and complete UI handlers. Run `npm run dev` in the frontend directory after those changes.

## Security
Do not use real funds or personal applicant data. The current contract permits repeat voting and lacks applicant-ID validation; its cumulative donation counter is not decremented on rewards. Add tests and review access control, accounting and privacy before any deployment. No compilation or security audit was performed.
