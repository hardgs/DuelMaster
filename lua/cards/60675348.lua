-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60675348, "Dinomists Howling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card is already face-up in your Spell & Trap Zone: You can Tribute 1 \"Dinomist\" monster, then target 1 card your opponent controls; return it to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "dinomist" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
