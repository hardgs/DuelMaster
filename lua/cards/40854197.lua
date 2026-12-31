-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40854197, "Elemental HERO Absolute Zero", function(c)
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    description = "If this card leaves the field: Destroy all monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
