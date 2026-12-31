-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25769732, "Machine Conversion Factory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Machine Conversion Factory",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Machine monster. It gains 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
