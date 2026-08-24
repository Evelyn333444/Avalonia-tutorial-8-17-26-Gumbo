#!/usr/bin/env bash
set -euo pipefail

# Installs the .NET SDK (required for `dotnet new`), Avalonia templates,
# and scaffolds FirstApp in this folder.

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
DOTNET_ROOT="${DOTNET_ROOT:-$HOME/.dotnet}"

echo "==> Installing .NET SDK 8.0 to $DOTNET_ROOT"
curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh
bash /tmp/dotnet-install.sh --channel 8.0 --install-dir "$DOTNET_ROOT"

export DOTNET_ROOT
export PATH="$DOTNET_ROOT:$DOTNET_ROOT/tools:$PATH"

echo "==> Verifying SDK"
dotnet --version

echo "==> Installing Avalonia project templates"
dotnet new install Avalonia.Templates

echo "==> Creating Avalonia app: FirstApp"
cd "$PROJECT_DIR"
if [[ -d FirstApp ]]; then
  echo "FirstApp already exists — skipping scaffold."
else
  dotnet new avalonia.app -o FirstApp
fi

echo ""
echo "Done. Next steps:"
echo "  cd \"$PROJECT_DIR/FirstApp\""
echo "  dotnet run"
echo ""
echo "If 'dotnet' is not found in new terminals, add this to ~/.zprofile:"
echo "  export DOTNET_ROOT=\"\$HOME/.dotnet\""
echo "  export PATH=\"\$PATH:\$DOTNET_ROOT:\$DOTNET_ROOT/tools\""
