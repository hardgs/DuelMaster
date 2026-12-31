-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27967615, "Fusion Weapon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Weapon",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", levelMax = 6, isFusion = true } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Level 6 or lower Fusion Monster. The equipped monster gains 1500 ATK and DEF.",
    stat = { atk = 1500, def = 1500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
