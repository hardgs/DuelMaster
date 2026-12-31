-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87800375, "Until Noble Arms are Needed Once Again", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Excavate cards from the top of your Deck, equal to the number of \"Noble Arms\" Equip Spells you control, and if you do, add 1 of them to your hand, also place the remaining cards on top of your Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, except the turn this card was sent to the GY; Special Summon from your Deck, 1 \"Noble Knight\" monster with a different name from the cards you control or in your GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
