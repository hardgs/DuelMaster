-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64681263, "Localized Tornado", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Shuffle all cards from your hand and Graveyard into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
