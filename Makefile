.PHONY: up down tx clean logs

up:
	mkdir -p data
	# Start Reth Node
	podman run -d \
		--name eth-node \
		--replace \
		-p 8545:8545 \
		-p 30303:30303 \
		-p 9001:9001 \
		-v ./data:/root/.local/share/reth:Z \
		ghcr.io/paradigmxyz/reth:latest \
		node --dev --dev.block-time 12s --http --http.addr 0.0.0.0 --http.corsdomain "*" --http.api "eth,net,web3,debug,trace,ots" --metrics 0.0.0.0:9001

	# Start Otterscan
	podman run -d \
		--name explorer \
		-p 5100:80 \
		otterscan/otterscan:latest

down:
	podman rm -f eth-node explorer

clean: down
	sudo rm -rf data

tx:
	cast send \
		--rpc-url http://127.0.0.1:8545 \
		--private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
		--value 1wei \
		0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266

logs:
	podman logs -f eth-node
