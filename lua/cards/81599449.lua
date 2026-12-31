-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81599449, "Chemicritter Carbo Crab", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} During your Main Phase: You can send 1 Gemini monster from your Deck to the Grav",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
