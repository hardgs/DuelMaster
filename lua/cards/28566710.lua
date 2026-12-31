-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28566710, "Last Turn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This card can only be activated during your opponent's turn when your Life Points are 1000 or less. Select 1 monster on your side of the field and send all other cards on the field and in their respective owners' hands to their respective Graveyards. After that, your opponent selects and Special Sum",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
