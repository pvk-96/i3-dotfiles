#!/usr/bin/env zsh

# -----------------------------
# Typing animation function
# -----------------------------
type_text() {
  local text="$1"
  local delay=0.03
  for ((i=1; i<=${#text}; i++)); do
    print -n "${text[i]}"
    sleep $delay
  done
  echo
}

# -----------------------------
# Nerdy quotes pool
# -----------------------------
quotes=(
  "A long time ago, in a terminal far, far away..."
  "One does not simply exit the terminal."
  "With great power comes great responsibility."
  "I am vengeance. I am the night. I am the shell."
  "The Force will be with you. Always."
  "Even the smallest command can change the course of the system."
  "Hello World"
  "My Friends, You Bow to No One"
)

RANDOM_QUOTE=${quotes[$RANDOM % ${#quotes[@]} + 1]}

# -----------------------------
# Clear once at start
# -----------------------------
clear

# Vertical padding so content is not stuck at the top
echo
echo

# -----------------------------
# Show animated quote
# -----------------------------
type_text "$RANDOM_QUOTE"

# Space between quote and banner
echo
echo

# -----------------------------
# Show banner WITHOUT clearing
# -----------------------------
if [[ -f ~/.config/zsh/banner.txt ]]; then
  cat ~/.config/zsh/banner.txt
fi

echo

