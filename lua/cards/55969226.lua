-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55969226, "Blue Dragon Summoner", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can add 1 Dragon, Warrior, or Spellcaster Normal Monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
