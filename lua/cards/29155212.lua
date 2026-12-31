-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29155212, "Pumpking the King of Ghosts", function(c)
  c:continuous{
    range = { "monster" },
    description = "Also, during your Standby Phase, if \"Castle of Dark Illusions\" is on the field: This card gains 100 ATK/DEF.",
    stat = { atk = 100, def = 100 },
  }
end)
