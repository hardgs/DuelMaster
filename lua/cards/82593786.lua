-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82593786, "Bacon Saver", function(c)
  c:ignition{
    range = { "grave" },
    description = "During either player's Battle Step, while an attack is occurring: You can banish this card from your Graveyard; negate the attack.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
