-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85306040, "Goblin Elite Attack Force", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, it is changed to Defense Position at the end of the Battle Phase, and its battle position cannot be changed until the end of your next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
