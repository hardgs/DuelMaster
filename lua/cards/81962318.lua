-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81962318, "Dragunity Tribus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned, you can send 1 Level 3 or lower Dragon-Type monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
