-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1828513, "Shadow of the Six Samurai - Shien", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can detach 1 material from this card, then target 1 \"Six Samurai\" monster you control with less than 2000 ATK; its original ATK becomes 2000 until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 2000 })
    end,
  }
end)
