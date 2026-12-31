-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98153934, "Phantom Knights' Spear", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Each time your opponent activates a card or effect that targets a \"The Phantom Knights\" monster(s) you control, inflict 500 damage to your opponent immediately after it resolves. If a DARK monster you control would be destroyed by battle or an opponent's card effect, you can banish this card from yo",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
