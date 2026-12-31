-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1082946, "Pyro Clock of Destiny", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Move the turn count forward by 1 turn. The turn in which this card is activated continues as normal.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
