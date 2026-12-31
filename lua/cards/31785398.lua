-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31785398, "Ready for Intercepting", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Warrior or Spellcaster monster on the field; change that target to face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Spellcaster", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
