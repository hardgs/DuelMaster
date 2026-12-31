-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35480699, "Book of Eclipse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Change all face-up monsters on the field to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
