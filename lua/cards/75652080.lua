-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75652080, "Double Cyclone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Spell/Trap you control and 1 Spell/Trap your opponent controls; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
