-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(596051, "Snake Fang", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Decrease 1 selected monster's DEF by 500 points during the turn this card is activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
