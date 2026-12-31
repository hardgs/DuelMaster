-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98162021, "Shien's Daredevil", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned: Place 1 Bushido Counter on it (max. 1).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Bushido", n = 1, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK while it has a Bushido Counter on it.",
    stat = { atk = 300 },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up card on the field that you can place a Bushido Counter on; remove 1 Bushido Counter from this card, then place it on that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "Bushido", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
