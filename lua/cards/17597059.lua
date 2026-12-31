-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17597059, "Byser Shock", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Return all Set cards on the field to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
