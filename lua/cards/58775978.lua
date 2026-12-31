-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58775978, "Nightmare's Steelcage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card remains on the field for 2 of your opponent's turns. While this card is face-up on the field, no monsters can attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
