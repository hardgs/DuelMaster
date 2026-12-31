-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87047074, "Inzektor Crossbow - Zektarrow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inzektor Crossbow - Zektarrow",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "inzektor" }, kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an \"Inzektor\" monster. It gains 500 ATK. Your opponent cannot activate cards or effects in response to the activation of the equipped monster's effects.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
