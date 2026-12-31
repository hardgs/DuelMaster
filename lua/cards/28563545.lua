-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28563545, "Dragon Seeker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned or Flip Summoned, destroy 1 face-up Dragon-Type monster on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
