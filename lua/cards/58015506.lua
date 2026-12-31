-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58015506, "Pikeru's Second Sight", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Until your opponent's second End Phase, your opponent shows you all cards that they draw before adding them to their hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
