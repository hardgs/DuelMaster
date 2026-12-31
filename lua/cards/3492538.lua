-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3492538, "Insect Armor with Laser Cannon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Insect Armor with Laser Cannon",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Insect", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an Insect monster. It gains 700 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
