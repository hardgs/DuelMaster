-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14729426, "Interplanetary Invader \"A\"", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gain control of a monster that attacks this face-up Attack Position card, at the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
