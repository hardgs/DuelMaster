-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46404281, "Laval Magma Cannoneer", function(c)
  c:ignition{
    range = { "hand" },
    description = "Up to twice per turn: You can send 1 FIRE monster from your hand to the Graveyard; inflict 500 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { attribute = "FIRE", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
