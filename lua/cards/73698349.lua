-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73698349, "Giant Orc", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, it is changed to Defense Position at the end of the Battle Phase. You cannot change this battle position until the end of your next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
