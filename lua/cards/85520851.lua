-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85520851, "Super Conductor Tyranno", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 monster; inflict 1000 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
