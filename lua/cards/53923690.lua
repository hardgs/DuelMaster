-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53923690, "Omega Judgment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Monster Card in your Spell & Trap Zone and 2 cards your opponent controls; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
