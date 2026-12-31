-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23701465, "Primal Seed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If \"Black Luster Soldier - Envoy of the Beginning\" or \"Chaos Emperor Dragon - Envoy of the End\" is on the field: Target 2 of your banished cards; add both those targets to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
