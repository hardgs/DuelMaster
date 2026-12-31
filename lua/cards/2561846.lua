-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2561846, "Corruption Cell \"A\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Place 1 A-Counter on 1 face-up monster on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
