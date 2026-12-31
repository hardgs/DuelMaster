-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31386180, "Tiras, Keeper of Genesis", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "At the end of the Battle Phase, if this card attacked or was attacked: Target 1 card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: Detach 1 Xyz Material from this card.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
