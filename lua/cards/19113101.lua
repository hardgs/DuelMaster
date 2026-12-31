-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19113101, "Interceptomato", function(c)
  c:ignition{
    range = { "grave" },
    description = "During your opponent's turn: You can banish this card from your Graveyard; this turn, any effect damage you take becomes 0 (this is a Quick Effect).",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
