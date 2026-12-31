-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37684215, "Fusion Sword Murasame Blade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Sword Murasame Blade",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Warrior-Type monster. It gains 800 ATK. While equipped to a monster, this card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Warrior-Type monster. It gains 800 ATK. While equipped to a monster, this card cannot be destroyed by card effects.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
