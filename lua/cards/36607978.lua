-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36607978, "Mystical Moon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Mystical Moon",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Beast-Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Beast-Warrior-Type monster. It gains 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
