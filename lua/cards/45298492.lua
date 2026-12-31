-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45298492, "Scarred Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target face-up Warrior-Type monsters for attacks, except this one. Once per turn, if this card would be destroyed by battle, it is not destroyed.",
  }
end)
