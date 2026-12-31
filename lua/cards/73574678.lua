-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73574678, "Amazoness Blowpiper", function(c)
  c:continuous{
    range = { "monster" },
    description = "It loses 500 ATK until the end of this turn.",
    stat = { atk = -500 },
  }
end)
