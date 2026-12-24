#!/usr/bin/env bash
set -euo pipefail

if ! command -v curl >/dev/null 2>&1; then
	echo "Error: curl is required but is not installed." >&2
	exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
	echo "Error: npm is required but is not installed." >&2
	exit 1
fi

sudo apt-get install -y unzip

echo "Installing Claude Code CLI..."
npm install -g @anthropic-ai/claude-code
echo "Claude Code CLI installation complete."

echo "Installing Codex CLI..."
npm install -g @openai/codex
echo "Codex CLI installation complete."

echo "Pulling CLAUDE.md from gist..."
mkdir -p "$HOME/.claude"
curl -fsSL "https://gist.githubusercontent.com/bascoe10/1469e3e476c40a17296d0c68b5337b6e/raw/CLAUDE.md" -o "$HOME/.claude/CLAUDE.md"
echo "CLAUDE.md installed to ~/.claude/CLAUDE.md."

echo "Installing AWS CLI..."
if command -v aws >/dev/null 2>&1; then
	echo "AWS CLI already installed: $(aws --version)"
else
	curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o /tmp/awscliv2.zip
	unzip -q /tmp/awscliv2.zip -d /tmp
	sudo /tmp/aws/install
	rm -rf /tmp/awscliv2.zip /tmp/aws
	echo "AWS CLI installation complete."
fi

echo "Installing ponytail skills for Claude Code and Codex..."
claude plugin marketplace add DietrichGebert/ponytail
claude plugin install ponytail@ponytail
codex plugin marketplace add DietrichGebert/ponytail
codex plugin add ponytail@ponytail
echo "ponytail installed. In Codex, run /hooks once to trust its hooks."

echo "Installing Claude Code dev plugins..."
claude plugin marketplace add anthropics/claude-plugins-official
for plugin in security-guidance context7 pyright-lsp ruby-lsp kotlin-lsp; do
	claude plugin install "$plugin@claude-plugins-official"
done
echo "Claude Code dev plugins installed."

echo "Installing language servers..."
npm install -g pyright

if command -v gem >/dev/null 2>&1; then
	gem install ruby-lsp
else
	echo "Ruby not found; skipping ruby-lsp."
fi

if command -v kotlin-lsp >/dev/null 2>&1; then
	echo "Kotlin language server already installed."
else
	KOTLIN_LSP_VERSION=271.4960.0
	curl -fsSL "https://download.jetbrains.com/language-server/kotlin-server/$KOTLIN_LSP_VERSION/kotlin-server-$KOTLIN_LSP_VERSION.tar.gz" -o /tmp/kotlin-lsp.tar.gz
	mkdir -p "$HOME/.local/share"
	tar -xzf /tmp/kotlin-lsp.tar.gz -C "$HOME/.local/share"
	rm -f /tmp/kotlin-lsp.tar.gz
	sudo ln -sf "$HOME/.local/share/kotlin-server-$KOTLIN_LSP_VERSION/bin/intellij-server" /usr/local/bin/kotlin-lsp
fi
echo "Language servers installed."
