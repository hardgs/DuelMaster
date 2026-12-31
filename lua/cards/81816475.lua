-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81816475, "Overlay Eater", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your Graveyard; take 1 Xyz Material from a monster your opponent controls and attach it to an Xyz Monster you control as Xyz Material.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
