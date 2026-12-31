-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55226821, "Lightning Blade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Lightning Blade",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Warrior-Type monster. It gains 800 ATK. All WATER monsters lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return kit.matches({ race = "Warrior", attribute = "WATER", kind = "monster" }, t, g) end,
  }
end)
