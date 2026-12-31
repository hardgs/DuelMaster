-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39091951, "Pandaborg", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can pay 800 Life Points to Special Summon 1 Level 4 Psychic-Type monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Psychic", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
