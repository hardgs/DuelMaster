-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64797746, "Nordic Relic Svalinn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you control an \"Aesir\" monster: You can negate the effects of all face-up cards your opponent currently controls, until the end of this turn. You can Tribute 1 \"Nordic\" monster, then target 1 \"Aesir\" monster in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "nordic" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "aesir" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
