-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47457347, "Omega Summon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target any number of your banished \"Invoked\" monsters with different names; Special Summon them in Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "banished", who = "me", filter = { names = { "invoked" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
