-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32825095, "White Moray", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned from the GY: You can treat it as a Tuner this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
