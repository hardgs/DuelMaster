-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59919307, "Back to the Front", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster in your GY; Special Summon it in Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
