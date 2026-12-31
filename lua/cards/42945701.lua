-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42945701, "Spiritual Fire Art - Kurenai", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 FIRE monster; inflict damage to your opponent equal to that monster's original ATK.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "FIRE", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
