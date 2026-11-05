<<<<<<< HEAD
# Docs: Markdown dowcuments, notes, and protocols
=======
# Docs: Markdown documents, notes and protocols
>>>>>>> a0624448d12cebf4d09677a065ef74c5c4920e3a
GIT HUB Commands
git add * "adds all changes made"
or 
git add [file] "adds specified file"
git commit -m "comment" - "commits changes with a comment"
git push - "uploads all changes you have commited to github"
git pull - "pulls al changes made by others"
git status - "shows the status of whats being pushed"
git checkout -- . "gets rid of local changes in case of errors while pushing/pulling"
nohup sh scripts/orthofinder_scripts.sh (to run script and send it to run in the back)
sh scripts/orthofinder_scripts.sh logfile >orthofinder_logfile.txt 2>&1 (before this we have to create a logfile, we will save all its outputs into a logfile while it runs in the background to check its progression)
 
top (to check if its running (tells you everything that is running))