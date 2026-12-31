-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66194206, "Lightsworn Judgment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Place this card on top of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card is sent from the Deck to the Graveyard by a \"Lightsworn\" monster's effect: You can add 1 \"Judgment Dragon\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "judgment dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
