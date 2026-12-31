-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5703682, "Thousand Energy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the original ATK and DEF of all face-up Level 2 Normal Monsters (except Tokens) on your side of the field by 1000 points until the End Phase. Destroy all Level 2 Normal Monsters on your side of the field during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 2, faceUp = true }, n = { min = 1, max = 99, all = true } }, delta = 1000, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 2 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
