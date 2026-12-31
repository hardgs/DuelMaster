-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56993276, "Wattcancel", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent would Normal or Special Summon a monster: Discard 1 \"Watt\" monster; negate the Summon and destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "watt" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
