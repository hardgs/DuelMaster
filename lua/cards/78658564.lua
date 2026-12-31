-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78658564, "Goblin Attack Force", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, it is changed to Defense Position at the end of the Battle Phase, and its battle position cannot be changed until the End Phase of your next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
