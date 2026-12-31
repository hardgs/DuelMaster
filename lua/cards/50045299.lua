-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50045299, "Dragon Capture Jar", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change all face-up Dragon-Type monsters on the field to Defense Position, also they cannot change their battle positions.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
