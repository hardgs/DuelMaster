-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63224564, "Cyber Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Cyber Shield",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "harpie lady", "harpie lady sisters" } } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to \"Harpie Lady\" or \"Harpie Lady Sisters\". It gains 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
