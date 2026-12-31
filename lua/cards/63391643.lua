-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63391643, "Thousand Knives", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control \"Dark Magician\": Target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
