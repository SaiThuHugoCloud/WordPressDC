#!/bin/bash

# Golden Beauty Site Backup Script
# Usage: ./scripts/backup.sh

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Load environment variables
source ../.env

# Backup directory
BACKUP_DIR="../backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="golden_beauty_backup_$DATE"

echo -e "${YELLOW}Starting backup for Golden Beauty Website...${NC}"

# Create backup directory
mkdir -p $BACKUP_DIR

# Backup database
echo -e "${YELLOW}Backing up database...${NC}"
docker exec beauty_db mysqldump -u root -p"$MYSQL_ROOT_PASSWORD" \
    --databases $MYSQL_DATABASE wordpress_beauty_backup \
    > "$BACKUP_DIR/${BACKUP_NAME}_database.sql"

# Backup WordPress files
echo -e "${YELLOW}Backing up WordPress files...${NC}"
tar -czf "$BACKUP_DIR/${BACKUP_NAME}_wordpress.tar.gz" \
    --exclude="wp-content/cache" \
    --exclude="wp-content/upgrade" \
    ../wordpress

# Backup uploads
echo -e "${YELLOW}Backing up uploads...${NC}"
tar -czf "$BACKUP_DIR/${BACKUP_NAME}_uploads.tar.gz" ../uploads

# Create backup info file
cat > "$BACKUP_DIR/${BACKUP_NAME}_info.txt" << EOF
Golden Beauty Website Backup
Date: $(date)
Database: $MYSQL_DATABASE
WordPress Version: $(docker exec beauty_wordpress cat /var/www/html/wp-includes/version.php | grep "\\$wp_version" | head -1 | cut -d"'" -f2)
Backup Contents:
- Database dump
- WordPress core files
- Uploads directory
EOF

echo -e "${GREEN}Backup completed successfully!${NC}"
echo -e "${GREEN}Backup files:${NC}"
ls -la "$BACKUP_DIR/${BACKUP_NAME}"*

# Cleanup old backups (keep last 7 days)
find $BACKUP_DIR -name "golden_beauty_backup_*" -mtime +7 -delete
echo -e "${YELLOW}Cleaned up backups older than 7 days${NC}"