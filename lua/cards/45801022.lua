-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45801022, "Wattlemur", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this card in its owner's possession is destroyed by your opponent's card (either by battle or by card effect): Your opponent cannot conduct their Battle Phase during their next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
