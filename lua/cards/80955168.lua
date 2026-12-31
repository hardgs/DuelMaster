-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80955168, "Trap of the Imperial Tomb", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Zombie monster(s) is Special Summoned from your opponent's GY to your field: Target 2 cards on the field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
