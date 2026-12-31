-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45227328, "Salamangreat Gearblade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Salamangreat\" monster from your hand or GY, and if you do, equip this card to it. You can send 1 \"Salamangreat\" monster from your Deck to the GY; the equipped monster gains ATK equal to the sent monster's Level x 300.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "salamangreat" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY: You can shuffle 3 \"Salamangreat\" cards from your GY into the Deck, except Equip Spells, and if you do, add this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "salamangreat" } }, n = { min = 3, max = 3 } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
