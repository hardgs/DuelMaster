-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75782277, "Harpies' Hunting Ground", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Harpies' Hunting Ground",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Winged Beast monsters gain 200 ATK/DEF. If any \"Harpie Lady\" or \"Harpie Lady Sisters\" is Normal or Special Summoned: The player who conducted the Summon targets 1 Spell/Trap on the field; that player destroys that target.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ names = { "harpie lady", "harpie lady sisters" }, race = "Winged Beast", kind = "spelltrap", isNormal = true }, t, g) end,
  }
end)
