-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32231618, "Prediction Princess Coinorma", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can Special Summon 1 Level 3 or higher Flip monster from your hand or Deck in face-down Defense Position, also you cannot activate monster effects for the rest of this turn, except \"Prediction Princess\" monsters'.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", levelMin = 3, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
