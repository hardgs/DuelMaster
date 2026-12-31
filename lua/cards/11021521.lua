-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11021521, "Neko Mane King", function(c)
  c:ignition{
    range = { "monster" },
    description = "During your opponent's turn, when this card in your possession is sent to your Graveyard by an opponent's card effect: It becomes the End Phase of this turn.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
