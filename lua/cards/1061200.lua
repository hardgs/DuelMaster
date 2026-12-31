-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1061200, "F.A. City Grand Prix", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card on the field is destroyed by a card effect: You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. City Grand Prix\". City Grand Prix\" once per turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "f.a." } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
