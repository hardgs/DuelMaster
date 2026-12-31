-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95360850, "Shield Warrior", function(c)
  c:ignition{
    range = { "grave" },
    description = "During damage calculation, in either player's turn: You can banish this card from your Graveyard; monsters you control cannot be destroyed by this battle.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
