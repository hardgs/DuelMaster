-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77876207, "Secret Pass to the Treasures", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up monster with an ATK equal to 1000 points or less on your side of the field. During the turn this card is activated, the selected monster can attack your opponent's Life Points directly.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
