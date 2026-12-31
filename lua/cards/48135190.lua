-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48135190, "Gravelstorm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Spell/Trap Card on each side of the field; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
