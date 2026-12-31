-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1050186, "Satellarknight Unukalhai", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can send 1 \"tellarknight\" card from your Deck to the Graveyard, except \"Satellarknight Unukalhai\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "tellarknight" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
