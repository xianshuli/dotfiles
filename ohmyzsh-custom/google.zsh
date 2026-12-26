# Google-specific settings extracted from ohmyzsh fork.

# add this to support g4d and hgd commands (guarded for non-Google machines)
[[ -f /etc/bash_completion.d/g4d ]] && source /etc/bash_completion.d/g4d
[[ -f /etc/bash_completion.d/hgd ]] && source /etc/bash_completion.d/hgd

# colorful text-based g4 diff through Git
export P4DIFF="git --no-pager diff --no-index"

alias prodplan='/google/data/ro/projects/prodplan/prodplan'
alias hg='hg --color=always'
alias cclean='/google/src/head/depot/google3/devtools/maintenance/cclean/cclean'
alias iwyu-aspect='/google/src/head/depot/google3/devtools/maintenance/include_what_you_use/iwyu-aspect'
alias schedule_cl='/google/data/ro/users/bo/bonan/schedule_cl'
alias kvcc="/google/bin/releases/ads-keyval/kvcc/kvcc"
alias sr="/google/bin/releases/superroot-team/tools/sr/sr"
alias pastebin="/google/src/head/depot/eng/tools/pastebin"

function gcert() {
  if [[ -n $TMUX ]]; then
    eval $(tmux show-environment -s)
  fi
  command gcert "$@"
}

# Return current citc snapshot, for inclusion in prompt (Google VM only).
citc_snapshot() {
  if [[ "$(pwd)" =~ (\/google\/src\/cloud\/[^\/]+\/[^\/]+\/).* ]]; then
    local CITC_DIR="${match[1]}"
    local SNAPSHOT_VERSION_FILE="$CITC_DIR.citc/snapshot_version"
    if [ -f "$SNAPSHOT_VERSION_FILE" ]; then
      echo -n "#"
      cat "${SNAPSHOT_VERSION_FILE}"
    fi
  fi
}
