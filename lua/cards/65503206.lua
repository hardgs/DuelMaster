-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65503206, "Scrap Soldier", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this face-up Defense Position card is selected as an attack target, destroy this card at the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by the effect of a \"Scrap\" card and sent to the Graveyard, you can select 1 \"Scrap\" monster in your Graveyard, except \"Scrap Soldier\", and add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
