-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37120512, "Sword of Dark Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Sword of Dark Destruction",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "DARK", kind = "monster" } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a DARK monster. It gains 400 ATK and loses 200 DEF.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
