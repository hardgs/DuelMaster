-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32756828, "Branded Beast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase, if you control a \"Bystial\" monster: You can Tribute 1 Dragon monster, then target 1 card your opponent controls; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can target 1 \"Branded\" Continuous Spell/Trap in your GY; place it face-up on your field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "branded" }, kind = "spelltrap", isContinuous = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
