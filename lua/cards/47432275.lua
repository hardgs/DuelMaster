-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47432275, "Kuribon", function(c)
  c:ignition{
    range = { "monster" },
    description = "During damage calculation, if this card is attacked by your opponent's monster: You can activate this effect; you take no battle damage from that battle, your opponent gains LP equal to the attacking monster's ATK, also you return this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
