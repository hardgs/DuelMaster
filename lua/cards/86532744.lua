-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86532744, "Number S39: Utopia Prime", function(c)
  c:ignition{
    range = { "banished" },
    description = "(Xyz Materials attached to that monster also become Xyz Materials on this card.) If your opponent's LP is at least 3000 higher than yours: You can detach 3 Xyz Materials from this card and pay LP so that you only have 10 left; destroy as many Special Summoned monsters your opponent controls as possi",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
