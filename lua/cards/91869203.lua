-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91869203, "Amazoness Archer", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 2 monsters; inflict 1200 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1200, who = "opponent" })
    end,
  }
end)
