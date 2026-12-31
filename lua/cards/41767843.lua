-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41767843, "Score the Melodious Diva", function(c)
  c:ignition{
    range = { "hand" },
    description = "During damage calculation (in either player's turn), if a \"Melodious\" monster you control battles an opponent's monster: You can send this card from your hand to the Graveyard; change that opponent's monster's ATK and DEF to 0, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
