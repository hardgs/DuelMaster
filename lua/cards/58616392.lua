-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58616392, "Doomdog Octhros", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the Graveyard: Add 1 Level 8 Fiend-Type monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
