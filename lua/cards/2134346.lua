-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2134346, "Asura Priest", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Special Summoned. During the End Phase of the turn this card is Normal Summoned or flipped face-up: Return it to the hand. This card can attack all monsters your opponent controls once each.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
