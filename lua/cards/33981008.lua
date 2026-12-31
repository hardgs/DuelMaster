-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33981008, "The Grand Spellbook Tower", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase, if you have a Spellcaster-Type monster on your side of the field or in your Graveyard: You can place 1 \"Spellbook\" Spell Card from your Graveyard on the bottom of your Deck, except \"The Grand Spellbook Tower\", then draw 1 card.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "spelltrap", filter = { names = { "spellbook" }, kind = "spell" }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "When this card in your possession is destroyed by your opponent's card and sent to your Graveyard: You can Special Summon 1 Spellcaster-Type monster from your hand or Deck whose Level is less than or equal to the number of \"Spellbook\" Spell Cards in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave", "hand" }, filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
