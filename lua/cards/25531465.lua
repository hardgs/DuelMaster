-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25531465, "Magicat", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard for the Synchro Summon of a Spellcaster-Type Synchro Monster, you can return 1 Spell Card from your Graveyard to the top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
