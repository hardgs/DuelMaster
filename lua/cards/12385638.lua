-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12385638, "Kozmourning", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard; the first time you would take battle damage from a battle involving a \"Kozmo\" monster you control this turn, gain that much LP, instead.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
