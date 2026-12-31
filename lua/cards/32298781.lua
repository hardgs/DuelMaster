-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32298781, "Triangle Power", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the original ATK and DEF of all face-up Level 1 Normal Monsters (except Tokens) on your side of the field by 2000 points until the End Phase. Destroy all Level 1 Normal Monsters on your side of the field during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 1, faceUp = true }, n = { min = 1, max = 99, all = true } }, delta = 2000, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 1 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
