-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32268901, "Salamandra", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Salamandra",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a FIRE monster. It gains 700 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
