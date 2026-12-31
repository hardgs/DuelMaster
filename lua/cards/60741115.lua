-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60741115, "Damage Eater", function(c)
  c:ignition{
    range = { "grave" },
    description = "During your opponent's turn, when your opponent activates a card or effect that would inflict damage, you can remove from play this card in your Graveyard to change that effect so it increases Life Points by the same amount instead.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
