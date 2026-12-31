-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31550470, "Escape from the Dark Dimension", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 of your banished DARK monsters; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { attribute = "DARK", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 2,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field, destroy that target, and if you do, banish it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
