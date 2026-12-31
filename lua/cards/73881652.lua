-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73881652, "Zoodiac Combo", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 \"Zoodiac\" Xyz Monster you control; attach 1 \"Zoodiac\" monster from your Deck to that Xyz Monster as Xyz Material. During either player's turn, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard, then target 5 \"Zoodiac\" cards in your Graveyard w",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "zoodiac" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
