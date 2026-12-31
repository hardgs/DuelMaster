-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37301660, "WINDS OF VICTORY", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "WINDS OF VICTORY",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 300 ATK, also it becomes WIND.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
