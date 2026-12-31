-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20985997, "Detonator Circle \"A\"", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy 1 face-up monster with an A-Counter(s), and then inflict 1000 damage to each player.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
