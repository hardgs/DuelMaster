-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26563200, "Muzurhythm the String Djinn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When a \"Djinn\" Xyz Monster you control is attacking an opponent's monster, during the Damage Step: You can detach 1 Xyz Material from this card; the attacking monster's ATK is doubled until the End Phase. You can only use this effect of \"Muzurhythm the String Djinn\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
