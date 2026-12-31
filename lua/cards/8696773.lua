-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8696773, "Hazy Flame Hydra", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
end)
