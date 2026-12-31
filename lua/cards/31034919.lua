-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31034919, "Mad Reloader", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle and sent to the GY: Send 2 cards from your hand to the GY, and if you do, draw 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
