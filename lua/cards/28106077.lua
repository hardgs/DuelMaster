-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28106077, "Cestus of Dagla", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Cestus of Dagla",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Fairy", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Fairy-Type monster. It gains 500 ATK. If it inflicts battle damage to your opponent: Gain LP equal to the damage inflicted.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
