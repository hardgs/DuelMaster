-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14235211, "Rider of the Storm Winds", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 Dragon Normal Monster you control; equip this monster from your hand or field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Dragon", kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If a monster equipped with this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "monster" },
    description = "If a monster equipped with this card would be destroyed, destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
