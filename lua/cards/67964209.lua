-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67964209, "Divine Dragon Aquabizarre", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can Tribute 1 other face-up WATER monster and select 1 Continuous or Field Spell Card in your Graveyard to return it to the top of your Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = { "deck", "grave" }, filter = { attribute = "WATER", kind = "spell", isContinuous = true, isFieldSpell = true, faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
