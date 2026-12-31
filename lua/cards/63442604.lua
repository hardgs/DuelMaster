-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63442604, "Physical Double", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your opponent's turn: Target 1 face-up monster your opponent controls; Special Summon 1 \"Mirage Token\" with the same Level, Type, Attribute, ATK, and DEF as that target. Destroy this Token during the End Phase.",
    condition = function(g) return (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Mirage", atk = 0, def = 0, level = 1 })
    end,
  }
end)
