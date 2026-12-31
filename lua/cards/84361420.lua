-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84361420, "Edge Hammer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Elemental HERO Bladedge\" to target 1 monster your opponent controls; destroy that target and inflict damage to your opponent equal to that target's original ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
