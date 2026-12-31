-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9322133, "Psychic Eraser Laser", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 monster your opponent controls that was Special Summoned from the Extra Deck to the GY, then your opponent gains LP equal to the original ATK or DEF of that monster (whichever is higher).",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
