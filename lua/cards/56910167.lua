-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56910167, "Superdreadnought Rail Cannon Gustav Max", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; inflict 2000 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
end)
