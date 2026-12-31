-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15317640, "B.E.S. Covered Core", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, put 2 counters on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles without a counter, destroy it at the end of the Damage Step.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
