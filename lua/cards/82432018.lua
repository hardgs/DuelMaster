-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82432018, "Mask of Brutality", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Mask of Brutality",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 1000 ATK and loses 1000 DEF. During each of your Standby Phases, pay 1000 LP or destroy this card.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
