-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47360060, "Hieratic Seal of Reflection", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell Card, Trap Card, or monster effect is activated: Tribute 1 \"Hieratic\" monster; negate the activation, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "hieratic" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
