-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38411870, "Needle Ceiling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When there are 4 or more monsters on the field: Destroy all face-up monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
