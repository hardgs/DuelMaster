-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99550630, "Sky Striker Maneuver - Afterburners!", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "If you control no monsters in your Main Monster Zone: Target 1 face-up monster on the field; destroy it, then, if you have 3 or more Spells in your GY, you can destroy 1 Spell/Trap on the field.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
