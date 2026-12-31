-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77428945, "Terrene Toothed Tsuchinoko", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned: Change all other Special Summoned monsters on the field to face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
