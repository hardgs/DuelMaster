-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15052462, "Violet Crystal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Violet Crystal",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Zombie", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is not treated as a \"Crystal\" card.)\nEquip only to a Zombie monster. It gains 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
