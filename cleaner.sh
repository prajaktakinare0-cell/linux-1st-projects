echo "This is my first project"

echo "--System Strorage Check--"

storage_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "your current disk usage is : $storage_usage%"

if [ $storage_usage -gt 70 ]
then
  echo "WARNING : Storage is greatter than 70% !"



  mkdir -p ~/system_backups

  tar -czf ~/system_backups/backup_$(date +%F).tar.gz ~/linux_projects

  echo "backup made successfully in ~/system_backups folder"

else
   echo "everything is good ! don't need to do  anything"
fi

