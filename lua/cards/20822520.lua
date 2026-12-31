-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20822520, "Spellbook Library of the Heliosphere", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have 5 or more \"Spellbook\" Spell Cards in your Graveyard: Excavate the top 2 cards of your Deck, add any excavated \"Spellbook\" Spell Cards to your hand, also shuffle the other cards into the Deck. You cannot activate any Spell Cards the turn you activate this card, except \"Spellbook\" Spell Ca",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
