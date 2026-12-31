-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41902352, "Blackwing - Kochi the Daybreak", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card was Special Summoned, it cannot be used as a Synchro Material.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
