-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41587307, "Broken Bamboo Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Broken Bamboo Sword",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 0 ATK.",
    stat = { atk = 0 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
