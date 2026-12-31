-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7373632, "Divine Evolution", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Divine Evolution",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "This card's activation and effect cannot be negated. Choose 1 monster you control whose original Type is Divine-Beast or whose original name is \"The Wicked Avatar\", \"The Wicked Dreadroot\", or \"The Wicked Eraser\", except a monster(s) already affected by \"Divine Evolution\", and it gains 1000 ATK/DEF, ",
    stat = { atk = 1000, def = 1000 },
  }
end)
