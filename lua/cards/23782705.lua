-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23782705, "Machina Sniper", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters cannot attack \"Machina\" monsters, except \"Machina Sniper\".",
  }
end)
