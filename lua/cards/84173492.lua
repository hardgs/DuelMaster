-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84173492, "Indomitable Fighter Lei Lei", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, it is changed to Defense Position at the end of the Battle Phase. This card's battle position cannot be changed until the end of your next turn, except with a card effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
