-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93473606, "Amaze Attraction Wonder Wheel", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can activate the following effect, based on which player controls the equipped monster; \u{25cf} You: During the Main Phase: Place 1 card from your hand on the bottom of the Deck, then draw 1 ca",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazement" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
