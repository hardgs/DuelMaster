-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68779682, "Labrynth Barrage", function(c)
  c:quick{
    range = { "set" },
    speed = 3,
    description = "When you activate a Set Normal Trap Card, except \"Labrynth Barrage\": This effect becomes that Normal Trap's effect when that card is activated, also until the end of your opponent's next turn after this card resolves, your opponent takes no effect damage from your card effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
