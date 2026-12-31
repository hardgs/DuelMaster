-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11587414, "The True Sun God", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Add 1 \"The Winged Dragon of Ra\" or 1 card that mentions it from your Deck to your hand, except \"The True Sun God\". Monsters, except \"The Winged Dragon of Ra\", cannot attack the turn they are Special Summoned.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the winged dragon of ra" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can send this card from the field, or 1 \"The Winged Dragon of Ra - Immortal Phoenix\" from your Deck, to the GY, then send 1 \"The Winged Dragon of Ra\" from your Monster Zone to the GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "the winged dragon of ra" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
