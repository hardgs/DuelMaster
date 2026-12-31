-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50243722, "Burst Rebirth", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 2000 Life Points, then target 1 monster in your Graveyard; Special Summon that target in face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
