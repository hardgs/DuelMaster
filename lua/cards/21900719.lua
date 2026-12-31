-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21900719, "Twin Swords of Flashing Light - Tryce", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Twin Swords of Flashing Light - Tryce",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Send 1 card from your hand to the Graveyard; equip this card to a monster. It loses 500 ATK, but it can make a second attack during each Battle Phase.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
