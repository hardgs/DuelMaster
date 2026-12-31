-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43318266, "Cloudian - Cirrostratus", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is in face-up Defense Position, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you Normal Summon this card, place 1 Fog Counter on it for each \"Cloudian\" monster on the field.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Fog", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can remove 2 Fog Counters from this card to destroy 1 monster on the field.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Fog", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
