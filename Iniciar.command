#!/bin/zsh
cd -- "${0:A:h}"
if [[ -d "$HOME/.local/node-v22.20.0-darwin-arm64/bin" ]]; then
  export PATH="$HOME/.local/node-v22.20.0-darwin-arm64/bin:$PATH"
fi
if ! command -v npm >/dev/null 2>&1; then
  print 'Instale Node.js 22 para iniciar o site.'
  read '?Pressione Enter para fechar.'
  exit 1
fi
if [[ ! -d node_modules ]]; then
  npm ci || exit 1
fi
npm run dev -- --open
