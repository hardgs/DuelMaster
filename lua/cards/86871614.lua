-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86871614, "Cloning", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent Normal or Flip Summons a monster that has a Level: Target that face-up monster; Special Summon 1 \"Clone Token\", with the same original Type, Attribute, Level, ATK, and DEF as that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Clone", atk = 0, def = 0, level = 1 })
    end,
  }
end)
