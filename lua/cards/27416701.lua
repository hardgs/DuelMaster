-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27416701, "Shiba-Warrior Taro", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When a card on the field is destroyed by battle or by a card effect, return this face-up card to its owner's hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
