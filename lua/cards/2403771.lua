-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2403771, "Power Tool Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can reveal 3 Equip Spell Cards from your Deck, then your opponent randomly adds 1 of them to your hand, and you shuffle the rest back into your Deck. If this card would be destroyed while equipped with an Equip Spell Card(s), you can send 1 of those cards to the Graveyard instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
