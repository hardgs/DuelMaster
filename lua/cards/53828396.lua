-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53828396, "Adhesive Explosive", function(c)
  c:ignition{
    range = { "monster" },
    description = "Then, during your opponent's next Standby Phase, destroy the monster this card is equipped to.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
