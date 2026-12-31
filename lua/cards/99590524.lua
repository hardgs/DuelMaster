-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99590524, "Treacherous Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you have no Trap Cards in your Graveyard: Target 2 monsters on the field; destroy those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
