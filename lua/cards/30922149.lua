-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30922149, "Side Effects?", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent draws 1 to 3 cards, then you gain 2000 LP for each card they drew with this effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
