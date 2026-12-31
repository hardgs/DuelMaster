-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58374719, "World Legacy Struggle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target Spells/Traps on the field, up to the number of co-linked monsters on the field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
