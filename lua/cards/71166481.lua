-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71166481, "Number 75: Bamboozling Gossip Shadow", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster activates its effect (Quick Effect): You can detach 2 materials from this card; the activated effect becomes \"both players draw 1 card\".",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other \"Number\" Xyz Monster you control; attach this card to it as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "number" }, kind = "monster", isXyz = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
