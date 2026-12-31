-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99877698, "Gravekeeper's Cannonholder", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 \"Gravekeeper's\" monster, except \"Gravekeeper's Cannonholder\"; inflict 700 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "gravekeeper's" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
end)
