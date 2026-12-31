-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5037726, "Spiritual Light Art - Hijiri", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 LIGHT monster to target 1 banished monster; your opponent can reveal 1 Trap Card from their hand to negate this card's effect, otherwise you Special Summon that monster.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
