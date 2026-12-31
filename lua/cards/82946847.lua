-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82946847, "Petiteranodon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "If this card is destroyed by a card effect and sent to the Graveyard: Special Summon 1 Level 4 or higher Dinosaur-Type monster from your Deck, but it cannot attack this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dinosaur", kind = "monster", levelMin = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
