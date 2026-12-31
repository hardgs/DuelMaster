-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8953369, "Kashtira Overlap", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster on the field; banish 1 monster with 1500 ATK/2100 DEF from your hand, your GY, or face-up on either field, and if you do, the targeted monster gains 1500 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", atk = 1500 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished and you control a \"Kashtira\" monster: You can target 1 Effect Monster your opponent controls; negate its effects until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "kashtira" }, kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
