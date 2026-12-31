-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57844634, "Nimble Musasabi", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can also Special Summon up to 2 \"Nimble Musasabi\" from your Deck to your opponent's side of the field in face-up Attack Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nimble musasabi" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
