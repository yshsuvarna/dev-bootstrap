# Minimal Powerlevel10k config. Run `p10k configure` to customize.
'builtin' 'local' '-a' 'p10k_left_prompt_elements'
p10k_left_prompt_elements=(dir vcs prompt_char)
'builtin' 'local' '-a' 'p10k_right_prompt_elements'
p10k_right_prompt_elements=(status command_execution_time background_jobs time)
typeset -g POWERLEVEL9K_MODE=nerdfont-complete
typeset -g POWERLEVEL9K_PROMPT_ADD_NEWLINE=true
typeset -g POWERLEVEL9K_TRANSIENT_PROMPT=always
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
