# SCRIPT : RESTORE POSTGRESQL

# Configuration
$PG_HOST = "localhost"
$PG_PORT = "5432"
$PG_USER = "postgres"
$PG_DB   = "ma_base"
$BACKUP_DIR = "/var/backups/postgresql"

# Mot de passe PostgreSQL
$env:PGPASSWORD = "mot_de_passe_postgres"

# Récupérer le dernier backup
$LAST_BACKUP = Get-ChildItem $BACKUP_DIR -Filter "*.backup" |
               Sort-Object LastWriteTime -Descending |
               Select-Object -First 1

if ($null -eq $LAST_BACKUP) {
    Write-Output "❌ Aucun backup trouvé"
    exit 1
}

# Restaurer la base
pg_restore `
  -h $PG_HOST `
  -p $PG_PORT `
  -U $PG_USER `
  -d $PG_DB `
  -c `
  -v `
  $LAST_BACKUP.FullName

# Vérification
if ($LASTEXITCODE -eq 0) {
    Write-Output "Restauration réussie depuis $($LAST_BACKUP.Name)"
} else {
    Write-Output "Erreur lors de la restauration"
}

