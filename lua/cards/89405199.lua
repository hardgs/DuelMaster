-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89405199, "Greed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a player draws cards because of a card effect, they take 500 damage during the End Phase for each card drawn by the card effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
