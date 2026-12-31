-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40048324, "Arcane Apprentice", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard for a Synchro Summon, you can add 1 \"Assault Mode Activate\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "assault mode activate" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
