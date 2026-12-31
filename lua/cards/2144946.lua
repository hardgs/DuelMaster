-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2144946, "F.A. Off-Road Grand Prix", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the Levels of all \"F.A.\" monsters on the field by 2 during the Main Phase only. You can only use each of the following effects of \"F.A. Off-Road Grand Prix\" once per turn.\n\u{25cf} When a \"F.A.\" monster you control is destroyed by battle: You can discard 1 random card from your opponent's hand.\n\u{25cf} ",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "f.a." } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
