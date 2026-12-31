-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37480144, "Column Switch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 monster in your Main Monster Zone; move that target to another of your Main Monster Zones.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
