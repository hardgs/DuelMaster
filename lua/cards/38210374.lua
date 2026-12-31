-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38210374, "Explossum", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 face-up Xyz Monster your opponent controls; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If a monster equipped with this card by this effect has no Xyz Materials, destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
