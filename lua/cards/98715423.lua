-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98715423, "Gravekeeper's Trap", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While \"Exchange of the Spirit\" is in your GY, your opponent cannot activate the effects of cards in the GY, or Special Summon monsters from the GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Main Phase: You can discard 1 card; add 1 \"Gravekeeper's\" or EARTH Fairy monster from your Deck to your hand. During your opponent's Draw Phase, before their normal draw, if this card is already face-up on the field: Declare 1 card name; look at the card(s) drawn for their normal draw, an",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gravekeeper's" }, race = "Fairy", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
