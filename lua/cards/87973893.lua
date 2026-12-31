-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87973893, "Inzektor Axe - Zektahawk", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inzektor Axe - Zektahawk",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "inzektor" }, kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an \"Inzektor\" monster. It gains 1000 ATK.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
