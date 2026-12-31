-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83239739, "Oyster Meister", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent from the field to the Graveyard, except when destroyed by battle: Special Summon 1 \"Oyster Token\" (Fish-Type/WATER/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Oyster", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
