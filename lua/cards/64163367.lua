-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64163367, "\"A\" Cell Incubator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time an A-Counter(s) is removed from play by a card effect, place 1 A-Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed, distribute the A-Counters on this card among face-up monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "distributeCounter", kind = "A", sel = { t = "self", n = { min = 1, max = 99, all = true } }, target = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
