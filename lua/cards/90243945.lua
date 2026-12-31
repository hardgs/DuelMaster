-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90243945, "Wightprincess", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 \"Wightprince\" from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "wightprince" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
