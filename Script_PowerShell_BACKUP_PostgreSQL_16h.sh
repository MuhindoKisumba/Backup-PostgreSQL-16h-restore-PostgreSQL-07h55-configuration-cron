# SCRIPT : BACKUP POSTGRESQL

# Configuration
$PG_HOST = "localhost"
$PG_PORT = "5432"
$PG_USER = "postgres"
$PG_DB   = "ma_base"
$BACKUP_DIR = "/var/backups/postgresql"
$DATE = Get-Date -Format "yyyy-MM-dd_HH-mm"
$BACKUP_FILE = "$BACKUP_DIR/$PG_DB`_$DATE.backup"

# Mot de passe PostgreSQL (solution simple)
$env:PGPASSWORD = "mot_de_passe_postgres"

# Créer le dossier s'il n'existe pas
if (!(Test-Path $BACKUP_DIR)) {
    New-Item -ItemType Directory -Path $BACKUP_DIR -Force
}

# Commande pg_dump
pg_dump `
  -h $PG_HOST `
  -p $PG_PORT `
  -U $PG_USER `
  -F c `
  -b `
  -v `
  -f $BACKUP_FILE `
  $PG_DB

# Vérification
if ($LASTEXITCODE -eq 0) {
    Write-Output "Backup PostgreSQL réussi : $BACKUP_FILE"
} else {
    Write-Output "Erreur lors du backup PostgreSQL"
}

