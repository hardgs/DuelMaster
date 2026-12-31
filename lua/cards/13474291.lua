-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13474291, "Cloudian - Storm Dragon", function(c)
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
end)
