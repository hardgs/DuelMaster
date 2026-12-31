-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52404456, "Madolche Messengelato", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card in your possession is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard: Shuffle this card into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned: You can add 1 \"Madolche\" Spell/Trap Card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "madolche" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
