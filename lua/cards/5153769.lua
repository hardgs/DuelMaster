-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5153769, "Majespecter Gust", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Majespecter\" card in your Pendulum Zone; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "majespecter" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
