-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33413279, "Explosive Magician", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can remove 2 Spell Counters from your field, then target 1 Spell/Trap your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
