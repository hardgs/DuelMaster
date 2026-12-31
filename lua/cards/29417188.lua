-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29417188, "Psi-Blocker", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn: You can declare 1 card name; cards with that name, and their effects, cannot be used until the end of your opponent's next turn.",
  }
end)
