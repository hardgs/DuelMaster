-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78564023, "Blackwing - Etesian of Two Swords", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a \"Blackwing\" monster you control battles an opponent's monster, and your opponent still controls that monster at the end of the Damage Step: You can send this card from your hand to the Graveyard; inflict 1000 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
