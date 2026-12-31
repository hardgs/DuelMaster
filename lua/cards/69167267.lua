-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69167267, "Basal Rose Shoot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Rose Dragon\" monster from your hand or GY in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "rose dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card is destroyed: You can target 1 of your \"Black Rose Dragon\", or 1 monster that mentions it, that is banished or in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "black rose dragon" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
