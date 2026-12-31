-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94703021, "Cluster Congester", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned and you control no Link Monsters: You can Special Summon 1 \"Congester Token\" (Cyberse/DARK/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Congester", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Battle Step, if a Link Monster you control is attacked (Quick Effect): You can banish this card from your GY and that Link Monster; Special Summon \"Congester Tokens\", up to the number of Link Monsters your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Congester Tokens", atk = 0, def = 0, level = 1 })
    end,
  }
end)
