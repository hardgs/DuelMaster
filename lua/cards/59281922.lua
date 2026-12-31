-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59281922, "Cyber Dragon Drei", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can make all \"Cyber Dragon\" you currently control become Level 5.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished: You can target 1 \"Cyber Dragon\" you control; it cannot be destroyed by battle or card effects this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "cyber dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
