-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(269012, "Mound of the Bound Creator", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Level 10 or higher monsters on the field cannot be targeted or destroyed by card effects. If a Level 10 or higher monster on the field destroys a monster by battle and sends it to the Graveyard: The player who controlled the destroyed monster takes 1000 damage.",
    props = { "cannot_be_targeted", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", levelMin = 10 }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card on the field is destroyed by a card effect and sent to the Graveyard: You can add 1 DIVINE monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DIVINE", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
