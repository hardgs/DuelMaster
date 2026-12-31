-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59784896, "Dark Zebra", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this is the only Monster Card in your control during your Standby Phase, it is changed to Defense Position. You cannot change the position of this card during the same turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
