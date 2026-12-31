-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28725004, "Tainted Wisdom", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this Attack Position card is changed to face-up Defense Position: Shuffle your Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
