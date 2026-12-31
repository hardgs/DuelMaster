-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39838559, "F.A. Circuit Grand Prix", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your \"F.A.\" monster destroys an opponent's monster by battle: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card on the field is destroyed by a card effect: You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. Circuit Grand Prix\". Circuit Grand Prix\" once per turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "f.a." } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
