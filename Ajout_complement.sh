# Donner les permissions
# ----------------------
chmod +x backup_postgres.ps1
chmod +x restore_postgres.ps1

# Planification avec CRON ⏰ (OBLIGATOIRE)
# ----------------------------------------
crontab -e

# Backup tous les jours à 16h
# ---------------------------
0 16 * * * /usr/bin/pwsh /chemin/backup_postgres.ps1 >> /var/log/pg_backup.log 2>&1

# Restore tous les jours à 07h55
# ------------------------------
55 7 * * * /usr/bin/pwsh /chemin/restore_postgres.ps1 >> /var/log/pg_restore.log 2>&1

# Sécurité (RECOMMANDÉ)
# Ne pas mettre le mot de passe en clair
# Utilise .pgpass
# ---------------------------------------
nano ~/.pgpass

# Contenu :
# ---------
localhost:5432:ma_base:postgres:mot_de_passe_postgres

# Puis :
# ------
chmod 600 ~/.pgpass

