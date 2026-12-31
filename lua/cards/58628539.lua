-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58628539, "Xyz Effect", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you Xyz Summon a monster: You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
