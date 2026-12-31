-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5990062, "Reversal Quiz", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send all cards in your hand and on your side of the field to the Graveyard. Call the type of card (Spell, Trap, or Monster) on top of your Deck. If you call it right, exchange your current Life Points with your opponent's current ones.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
