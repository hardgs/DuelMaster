-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49010598, "Divine Wrath", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a monster effect is activated: Discard 1 card; negate the activation, and if you do, destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
