-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20686759, "Morphtronic Rusty Engine", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Morphtronic\" monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "morphtronic" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
