-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12923641, "Swords of Concealing Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy this card during your 2nd Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card resolves, change all monsters your opponent controls to face-down Defense Position. Monsters your opponent controls cannot change their battle positions.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
