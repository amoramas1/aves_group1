

git config --global user.name "brooke-stew-art"
git config --global user.email "brookethestewart2019@gmail.com"

# Two extra settings that will make your life easier:
git config --global core.editor nano        # use nano (not vim) when git asks you to write a message
git config --global pull.rebase false       # when you pull, merge your teammates' changes with yours

# Check
git config --list

ssh-keygen -t ed25519 -C "brookethestewart2019@gmail.com"

# Print your PUBLIC key (the one ending in .pub)
cat ~/.ssh/id_ed25519.pub

ssh -T git@github@gmail.com

cd genomics_project

#MODIFY THE REP_USERNAME/aves_group1.git accordingly
git clone git@github.com:amoramas1/aves_group1.git

#aves_group1 will not necessarily be the name of the cloned directory
cd aves_group1/

ls -la

less README.md

