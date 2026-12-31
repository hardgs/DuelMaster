-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12863633, "Curse of the Circle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster your opponent controls; your opponent cannot Tribute it, or use it as a Synchro Material Monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
