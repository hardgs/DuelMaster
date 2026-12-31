-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79912449, "Mikanko Reflection Rondo", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Equip only to an opponent's monster. While you control a \"Mikanko\" monster, take control of that equipped monster. Neither player can activate the effects of the equipped monster while you control it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card leaves the field, send the equipped monster to the GY. You can only control 1 \"Mikanko Reflection Rondo\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
