# Installer PowerShell sur Ubuntu (si pas déjà fait)
# --------------------------------------------------
sudo apt update
sudo apt install -y powershell

# Vérifier 
# --------
pwsh --version

# Vérifier PostgreSQL
# ------------------
pg_dump --version
psql --version
