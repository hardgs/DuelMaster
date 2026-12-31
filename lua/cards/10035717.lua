-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10035717, "Weapon Change", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Once during each of your Standby Phases: You can pay 700 Life Points, then target 1 Warrior or Machine-Type monster you control; switch the current ATK and DEF of that target until the end of your opponent's next turn.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 700 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
