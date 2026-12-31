-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13846680, "Firestorm Prominence", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, destroy all face-down and non-FIRE monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "FIRE", kind = "monster", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
