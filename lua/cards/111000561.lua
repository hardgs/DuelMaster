-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(111000561, "Get Your Game On!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only play this card if you were present at the 2007 Yu-Gi-Oh! TRADING CARD GAME World Championship. The ATK of all your \"Elemental Hero\" and \"Neo-Spacian\" monsters on the field is doubled.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
