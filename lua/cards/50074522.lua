-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50074522, "Magnetic Mosquito", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroy all face-up Machine-Type monsters on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Machine", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
