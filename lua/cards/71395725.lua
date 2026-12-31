-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71395725, "Man Beast of Ares", function(c)
  c:continuous{
    range = { "monster" },
    description = "After a Chain (of 2 or more Links) resolves, this card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
