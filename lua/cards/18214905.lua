-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18214905, "Elementsaber Lapauila", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Spell/Trap Card is activated (Quick Effect): You can send 1 \"Elementsaber\" monster from your hand to the GY; negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "elementsaber" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
