-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67316075, "Darklord Nurse Reficule", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any effect that would make your opponent gain LP inflicts the same amount of damage to them, instead.",
  }
end)
