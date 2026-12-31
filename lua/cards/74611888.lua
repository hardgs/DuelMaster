-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74611888, "Turnabout", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If there is a face-up monster on the field whose current Level is different from its original Level: Change all monsters on the field to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
