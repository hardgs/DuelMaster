-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37880706, "Duelittle Chimera", function(c)
  c:continuous{
    range = { "monster" },
    description = "All FIRE monsters on the field gain 500 ATK/DEF, also all WATER monsters on the field lose 400 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can target 1 FIRE monster in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
