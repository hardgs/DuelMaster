-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80045583, "Ancient Gear Cannon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; inflict 500 damage to your opponent, and if you do, neither player can activate Trap Cards during the Battle Phase of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
