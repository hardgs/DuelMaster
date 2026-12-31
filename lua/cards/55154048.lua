-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55154048, "Nordic Relic Draupnir", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an \"Aesir\" or \"Nordic\" monster. It gains 800 ATK.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this face-up card on the field is destroyed by a card effect: You can add 1 \"Nordic Relic\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nordic relic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
