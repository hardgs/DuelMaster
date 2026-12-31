-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42167046, "Widespread Dud", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 2 face-up Attack Position monsters on the field. When any of the selected monsters are removed from the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed, destroy the selected monster(s).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
