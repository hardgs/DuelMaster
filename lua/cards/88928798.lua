-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88928798, "Guard Mines", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a card is activated with an effect that would target and destroy 1 monster you control. Negate the effect and destroy that card. Then inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
