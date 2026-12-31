-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30327674, "Chaos Witch", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can Tribute this card; Special Summon 2 \"Dark Beast Tokens\" (Fiend/DARK/Level 2/ATK 1000/DEF 500).",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Dark Beast Tokens", atk = 0, def = 0, level = 2, attribute = "DARK" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is banished from the hand or GY: You can Special Summon 2 \"Light Beast Tokens\" (Fairy/Tuner/LIGHT/Level 2/ATK 500/DEF 1000).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Light Beast Tokens", atk = 0, def = 0, level = 2, attribute = "LIGHT" })
    end,
  }
end)
