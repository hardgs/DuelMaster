-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63086455, "Terrors of the Overroot", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 card your opponent controls and 1 card in their GY; send that card on the field to the GY, and if you do, Set the other card from the GY to your opponent's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
