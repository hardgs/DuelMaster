-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57238939, "Genex Ally Remote", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select 1 face-up Tuner monster on the field. The selected monster's name is treated as \"Genex Controller\" until the End Phase.",
  }
end)
