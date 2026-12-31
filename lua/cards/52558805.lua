-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52558805, "Temtempo the Percussion Djinn", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card, then target 1 face-up Xyz Monster your opponent controls; detach 1 Xyz Material from that monster, and if you do, all \"Djinn\" Xyz Monsters you currently control gain 500 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "djinn" }, kind = "monster", isXyz = true }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
