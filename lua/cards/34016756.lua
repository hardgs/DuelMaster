-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34016756, "Riryoku", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 face-up monsters on the field; halve the ATK of 1 monster, and if you do, add that lost ATK to the other monster. These effects last until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "end_turn" })
    end,
  }
end)
