-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89194033, "Mystical Beast of Serket", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you do not control \"Temple of the Kings\", destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Banish any monster destroyed by battle with this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster by battle: It gains 500 ATK.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
