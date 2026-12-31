-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96084564, "Aileron", function(c)
  c:continuous{
    range = { "monster" },
    description = "(This card is always treated as a \"Sky Striker\" card.)\nA \"Sky Striker Ace\" monster equipped with this card gains 400 ATK.",
    stat = { atk = 400 },
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During the Main Phase (Quick Effect): You can target 1 \"Sky Striker Ace\" monster you control; equip this card from your hand or field to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "sky striker ace" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is destroyed: You can send 1 \"Sky Striker\" Spell from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "sky striker" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
