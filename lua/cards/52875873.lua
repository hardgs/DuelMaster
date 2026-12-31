-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52875873, "Evolution Burst", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control \"Cyber Dragon\": Target 1 card your opponent controls; destroy that target. \"Cyber Dragon\" cannot attack the turn you activate this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
