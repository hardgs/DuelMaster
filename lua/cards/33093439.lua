-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33093439, "Cyber Eltanin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Send all other face-up monsters on the field to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
