# Neovim / LazyVim — quick setup (Debian / WSL)

## 1. System packages
```bash
sudo apt update
sudo apt install -y git curl unzip build-essential ripgrep fd-find fzf python3 python3-venv
```

## 2. Neovim (latest stable, to /opt/nvim)
```bash
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim && sudo mkdir -p /opt/nvim
sudo tar -C /opt/nvim --strip-components=1 -xzf nvim-linux-x86_64.tar.gz
echo 'export PATH="/opt/nvim/bin:$PATH"' >> ~/.bashrc
```

## 3. Node.js via nvm (Mason needs npm)
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
# open a new shell
nvm install --lts
```

## 4. Language runtimes (Bicep needs .NET 10; PowerShell LSP needs pwsh)
```bash
wget https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb -O /tmp/ms.deb
sudo dpkg -i /tmp/ms.deb && sudo apt update
sudo apt install -y dotnet-runtime-10.0 powershell
```

## 5. Nerd Font
Install a Nerd Font (e.g. JetBrainsMono Nerd Font) and set it in the terminal.
On WSL: install it on **Windows** and select it in Windows Terminal.

## 6. Restore the config
```bash
git clone <your-repo-url> ~/development/files     # if not cloned yet
mkdir -p ~/.config
[ -e ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak   # back up any existing config
```

**Option A: symlink (recommended).** Edits in nvim go straight into the repo.
```bash
# ln -s <target (real folder)> <link name (where nvim looks)>
ln -s ~/development/files/nvim ~/.config/nvim

# verify
ls -l ~/.config/nvim
# ~/.config/nvim -> /home/<user>/development/files/nvim
```

**Option B: copy.** This is a standalone copy, so later changes must be copied back to the repo by hand.
```bash
cp -r ~/development/files/nvim ~/.config/nvim
```

## 7. First launch
Open a **new** terminal (so nvm/PATH are loaded), then:
```bash
nvim
```
- Lazy installs plugins (pinned by `lazy-lock.json`); Mason installs LSPs.
- Check with `:checkhealth`, `:Mason`, and `:LspInfo` in a `.py`, `.bicep`, `.ps1` file.

## Verify
```bash
nvim --version | head -1   # >= 0.11
node -v && npm -v
dotnet --list-runtimes     # Microsoft.NETCore.App 10.x
pwsh -v
```
