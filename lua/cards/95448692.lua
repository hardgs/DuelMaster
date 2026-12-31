-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95448692, "Damage Diet", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard; halve all effect damage you take this turn. (You cannot halve the same damage twice with this effect.)",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
