-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73146473, "Cross Porter", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 monster you control to the Graveyard and Special Summon 1 \"Neo-Spacian\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "neo-spacian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent to the Graveyard, you can add 1 \"Neo-Spacian\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "neo-spacian" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
