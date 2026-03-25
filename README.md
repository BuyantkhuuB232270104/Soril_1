
User@216-5 MINGW64 ~
$ git init
Initialized empty Git repository in C:/Users/User/.git/

User@216-5 MINGW64 ~ (master)
$ cd porject
bash: cd: porject: No such file or directory

User@216-5 MINGW64 ~ (master)
$ cd Project

User@216-5 MINGW64 ~/Project (master)
$ git add .

User@216-5 MINGW64 ~/Project (master)
$ git commit -u "Soriliin buh daalgawarig guitsetgesen"
error: pathspec 'Soriliin buh daalgawarig guitsetgesen' did not match any file(s) known to git

User@216-5 MINGW64 ~/Project (master)
$ git -u commit "Soriliin buh daalgawarig guitsetgesen"
unknown option: -u
usage: git [-v | --version] [-h | --help] [-C <path>] [-c <name>=<value>]
           [--exec-path[=<path>]] [--html-path] [--man-path] [--info-path]
           [-p | --paginate | -P | --no-pager] [--no-replace-objects] [--no-lazy-fetch]
           [--no-optional-locks] [--no-advice] [--bare] [--git-dir=<path>]
           [--work-tree=<path>] [--namespace=<name>] [--config-env=<name>=<envvar>]
           <command> [<args>]

User@216-5 MINGW64 ~/Project (master)
$ git remote add origin https://github.com/BuyantkhuuB232270104/Soril_1.git

User@216-5 MINGW64 ~/Project (master)
$ git add .

User@216-5 MINGW64 ~/Project (master)
$ git commit -u "Soriliin buh daalgawarig guitsetgesen"
error: pathspec 'Soriliin buh daalgawarig guitsetgesen' did not match any file(s) known to git

User@216-5 MINGW64 ~/Project (master)
$ git commit -m "Soriliin buh daalgawarig guitsetgesen"
Author identity unknown

*** Please tell me who you are.

Run

  git config --global user.email "you@example.com"
  git config --global user.name "Your Name"

to set your account's default identity.
Omit --global to set the identity only in this repository.

fatal: unable to auto-detect email address (got 'User@216-5.(none)')

User@216-5 MINGW64 ~/Project (master)
$ git config --global user.email "cbuyantkhuu@gmail.com"

User@216-5 MINGW64 ~/Project (master)
$ git config --global user.name BuyantkhuuB232270104

User@216-5 MINGW64 ~/Project (master)
$ git add .

User@216-5 MINGW64 ~/Project (master)
$ git commit -m "Soriliin buh daalgawarig guitsetgesen"
[master (root-commit) 0890b50] Soriliin buh daalgawarig guitsetgesen
 5 files changed, 172 insertions(+)
 create mode 100644 project/README.md
 create mode 100644 project/image-1.png
 create mode 100644 project/image-2.png
 create mode 100644 project/image.png
 create mode 100644 project/mysqlScript.sql

User@216-5 MINGW64 ~/Project (master)
$ git add .

User@216-5 MINGW64 ~/Project (master)
$ git commit -m "restore hiigegu bsnaa hiij dutuu zuilsig nemew"
[master 995c4dd] restore hiigegu bsnaa hiij dutuu zuilsig nemew
 4 files changed, 4 insertions(+), 1 deletion(-)
 create mode 100644 project/dro.png
 create mode 100644 project/image-3.png
 create mode 100644 project/restore.png

User@216-5 MINGW64 ~/Project (master)
$ git push origin master
info: please complete authentication in your browser...
Enumerating objects: 14, done.
Counting objects: 100% (14/14), done.
Delta compression using up to 20 threads
Compressing objects: 100% (12/12), done.
Writing objects: 100% (14/14), 322.00 KiB | 35.78 MiB/s, done.
Total 14 (delta 2), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (2/2), done.
To https://github.com/BuyantkhuuB232270104/Soril_1.git
 * [new branch]      master -> master

User@216-5 MINGW64 ~/Project (master)
$
