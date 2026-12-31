-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73148972, "Ruthless Denial", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 monster you control and send it to the Graveyard, and send 1 random card in your opponent's hand to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
