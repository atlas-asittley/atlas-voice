.PHONY: setup install-xtts install-piper evaluate evaluate-play help

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-18s\033[0m %s\n", $$1, $$2}'

setup: ## Create venv and install base dependencies
	./scripts/setup.sh

install-xtts: ## Install Coqui XTTS v2 into the venv
	./scripts/install-engine.sh xtts

install-piper: ## Install Piper TTS into the venv
	./scripts/install-engine.sh piper

evaluate: ## Run TTS evaluation (default: xtts)
	./scripts/evaluate.sh

evaluate-play: ## Run TTS evaluation with audio playback
	./scripts/evaluate.sh --play

evaluate-piper: ## Run TTS evaluation with Piper
	./scripts/evaluate.sh --engine piper
