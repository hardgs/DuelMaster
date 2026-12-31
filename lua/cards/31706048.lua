-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31706048, "World Legacy Survivor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Excavate the top 5 cards of your Deck, and if you do, add 1 excavated \"Krawler\" monster or \"World Legacy\" card to your hand, also send the remaining cards to the GY. Otherwise, shuffle all excavated cards into the Deck. For the rest of this turn after this card resolves, you cannot Special Summon mo",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
