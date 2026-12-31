-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89893715, "Laval Miller", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can send 2 \"Laval\" monsters from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "laval" }, kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
