-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70479321, "Performapal Drummerilla", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an attack is declared involving a monster you control and an opponent's monster: You can target that monster you control; it gains 600 ATK until the end of the Battle Phase (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned without Tributing, its Level becomes 4.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, value = 4, dur = "permanent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an attack is declared involving a monster you control and an opponent's monster: You can target that monster you control; it gains 600 ATK until the end of the Battle Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
    end,
  }
end)
