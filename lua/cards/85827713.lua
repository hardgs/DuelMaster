-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85827713, "Ghostrick Night", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While a \"Ghostrick\" monster is on the field, your opponent cannot Flip Summon. When this card in your possession is destroyed by your opponent's card and sent to your Graveyard: Your opponent cannot declare attacks for the rest of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
