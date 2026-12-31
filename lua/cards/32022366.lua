-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32022366, "Gravity Axe - Grarl", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Gravity Axe - Grarl",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 500 ATK. Monsters your opponent controls cannot change their battle positions.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
