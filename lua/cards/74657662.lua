-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74657662, "Vylon Material", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Vylon\" monster. It gains 600 ATK.",
    stat = { atk = 600 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this face-up card is sent from the field to the Graveyard: You can add 1 \"Vylon\" Spell Card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vylon" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
