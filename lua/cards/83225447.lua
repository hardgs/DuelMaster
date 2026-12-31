-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83225447, "Stim-Pack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Stim-Pack",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 700 ATK. During each of your Standby Phases, the equipped monster loses 200 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
