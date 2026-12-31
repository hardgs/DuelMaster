-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59208943, "Time Thief Perpetua", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase: You can detach 1 material from this card, then target 1 \"Time Thief\" monster in your GY, except \"Time Thief Perpetua\"; Special Summon that monster.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "time thief", "time thief perpetua" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other Xyz Monster you control; attach 1 \"Time Thief\" card from your Deck to it as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
