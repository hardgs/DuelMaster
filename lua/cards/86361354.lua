-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86361354, "Tribe-Shocking Virus", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 monster from your hand; destroy all face-up monsters on the field with the same Type as that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
