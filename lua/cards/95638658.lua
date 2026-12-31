-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95638658, "Shooting Star Bow - Ceal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shooting Star Bow - Ceal",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster loses 1000 ATK, but it can attack your opponent directly.",
    stat = { atk = -1000 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
