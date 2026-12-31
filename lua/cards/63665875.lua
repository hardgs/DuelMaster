-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63665875, "Goblin Zombie", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts battle damage to your opponent: Send the top card of their Deck to the GY.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent from the field to the GY: Add 1 Zombie monster with 1200 or less DEF from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", defMax = 1200 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
