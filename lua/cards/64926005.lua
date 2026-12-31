-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64926005, "Samurai of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is changed to face-up Defense Position: Destroy this card, and if you do, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
