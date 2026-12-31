-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1953925, "Ancient Gear Engineer", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate any Trap effects that target this card, and if you do, destroy that Trap Card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card attacked: Target 1 Spell/Trap Card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
