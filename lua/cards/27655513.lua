-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27655513, "Skreech", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle: Send 2 WATER monsters from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
