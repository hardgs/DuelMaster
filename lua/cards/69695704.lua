-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69695704, "Battlestorm", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Winged Beast-Type monster you control.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { race = "Winged Beast", kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Spell/Trap Card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
