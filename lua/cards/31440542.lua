-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31440542, "Rafflesia Seduction", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Take control of 1 face-up monster on your opponent's side of the field until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
