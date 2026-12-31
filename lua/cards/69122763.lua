-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69122763, "Deal of Phantom", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-up monster on the field. Increase the selected monster's ATK by 100 points for each monster in your Graveyard during the turn this card is activated. The number of monsters is applied when this card is activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
