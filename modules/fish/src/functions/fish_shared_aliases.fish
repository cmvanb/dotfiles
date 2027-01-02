#-------------------------------------------------------------------------------
# Fish aliases
#-------------------------------------------------------------------------------

function fish_shared_aliases

    # Git
    abbr -a g git
    abbr -a ga git add
    abbr -a gaa git add -A
    abbr -a gai git add -i
    abbr -a gb git branch -v
    abbr -a gbd git branch -D
    abbr -a gc git commit -m
    abbr -a gca git commit --amend
    abbr -a gcl git clone
    abbr -a gco git checkout
    abbr -a gcp git cherry-pick
    abbr -a gd git diff
    abbr -a gdd git -c delta.side-by-side=true diff
    abbr -a gdds git -c delta.side-by-side=true diff --staged
    abbr -a gds git diff --staged
    abbr -a gl git log --pretty=history
    abbr -a gp git push
    abbr -a gpa --function git-push-all-remotes
    abbr -a gpf git push --force-with-lease
    abbr -a gpu git pull --rebase
    abbr -a gr git remote -v
    abbr -a grb git rebase
    abbr -a grba git rebase --abort
    abbr -a grbc git rebase --continue
    abbr -a grbi git rebase -i
    abbr -a grc git rm --cached
    abbr -a grs git reset HEAD
    abbr -a grt git restore
    abbr -a grts git restore --staged
    abbr -a gs git status
    abbr -a gsh git show
    abbr -a gsd git -c delta.side-by-side=true show
    abbr -a gsm git showme
    abbr -a gsu git status -u
    abbr -a gss git switch
    abbr -a gsc git switch -c
    abbr -a wip "git add -A; git commit -m '[WIP]'"

    # Worktrunk
    abbr -a wtl wt list
    abbr -a wts wt switch

    # General
    alias bat "bat --force-colorization --no-paging --style=grid,numbers"
    abbr -a cl claude
    abbr -a e edit
    abbr -a ed edit
    abbr -a edi edit
    alias eza "eza -l --color=always --group-directories-first --time-style=long-iso"
    abbr -a ez eza
    abbr -a ls eza
    abbr -a lsa eza -a
    abbr -a lsd eza -a
    abbr -a lsi eza --git-ignore
    abbr -a lst eza -T --git-ignore
    abbr -a lsat eza -aT --git-ignore
    abbr -a lsta eza -aT --git-ignore
    abbr -a ip ip -c
    abbr -a oc opencode
    abbr -a rga rg --hidden --no-ignore
    abbr -a zz z -

    # Python
    abbr -a vv generate-venv.sh
    abbr -a va source venv/bin/activate.fish
    abbr -a vd deactivate

    # Docker
    abbr -a d docker
    abbr -a dc "docker compose"
    abbr -a dcu "docker compose up"
    abbr -a dcd "docker compose down"
    abbr -a dps "docker ps | view"
    abbr -a dv "docker volume"
    abbr -a dss "docker stop (docker ps -q)"
end
