-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(674561, "Dark Eruption", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 DARK monster with 1500 or less ATK in your GY; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "DARK", kind = "monster", atkMax = 1500 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
