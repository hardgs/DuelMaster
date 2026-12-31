-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63018132, "Dragon Manipulator", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Take control of 1 face-up Dragon-Type monster on your opponent's side of the field until the end of the End Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
