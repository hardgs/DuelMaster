-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81218874, "Infestation Ripples", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 500 Life Points to target 1 Level 4 or lower \"Steelswarm\" monster in your Graveyard; Special Summon it from the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "steelswarm" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
