-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48976825, "Burial from a Different Dimension", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target up to 3 banished monsters; return them to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "banished", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
