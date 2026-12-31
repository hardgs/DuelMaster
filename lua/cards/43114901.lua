-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43114901, "Gem-Knight Sardonyx", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is face-up on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} When this card destroys an opponent's monster by battle and sends it to the Graveyard: Yo",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gem-knight" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
