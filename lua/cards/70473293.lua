-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70473293, "Sunvine Cross Breed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Link Monster, then target 1 other Plant monster in your GY; Special Summon it, but negate its effects.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isLink = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Plant", kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
