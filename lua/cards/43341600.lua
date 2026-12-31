-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43341600, "Apple of Enlightenment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target cards in your opponent's GY, up to the number of \"Valkyrie\" monsters you control; banish them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "valkyrie" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
