-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45215453, "Vylon Delta", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is in face-up Defense Position during your End Phase, you can add 1 Equip Spell Card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
