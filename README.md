# Local Ethereum Lab (Reth)

This project runs a local Ethereum Node using [Reth](https://github.com/paradigmxyz/reth) and Podman.

## Prerequisites

- **Podman** installed.
- **Podman Compose** (optional, for `podman-compose` usage).

## Getting Started

### 1. Start the Network

Use the Makefile to start Reth and Otterscan:

```bash
make up
```

To stop and remove containers:

```bash
make down
```

To wipe data and start fresh:

```bash
make clean
make up
```


## Getting Started

### Access
- **Reth Node**: `http://127.0.0.1:8545`
- **Otterscan**: [`http://127.0.0.1:5100`](http://127.0.0.1:5100)
  - Ensure the "Erigon URL" in Otterscan is set to `http://127.0.0.1:8545`.

### Pre-funded Accounts (Molinanet)
The node is running in **Local Dev Mode**. Default accounts have 10,000 ETH:
- **0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266** (Private Key: `0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80`)

## Verification

To verify the node is functioning, send a test transaction:

1. **Broadcast Transaction (Otterscan)**:
   - Go to [http://127.0.0.1:5100/broadcast](http://127.0.0.1:5100/broadcast) (or click the 3 dots menu -> "Broadcast tx").
   - Paste the following **Raw Signed Transaction** (sends 1 wei from pre-funded account, Nonce 0):
     ```
     0x02f8688205398001843b9aca0082520894f39fd6e51aad88f6f4ce6ab8827279cfffb922660180c080a08597db00597e71b856ceb9c3afaa1edc92512273bc7b0dd33ec9b4d08dcd8caea02e56384efac29a85229f5facab44efdf2c0a22859127b3c9658bf5dcbc0b3ac5
     ```
   - Click "Send".
   - You should see the transaction hash and confirmation.


