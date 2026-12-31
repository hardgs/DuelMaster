-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81439173, "Foolish Burial", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 monster from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
