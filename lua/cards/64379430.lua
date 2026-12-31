-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64379430, "Doomsday Horror", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "If this card is destroyed and sent to the Graveyard: Return all banished DARK monsters to the Graveyards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
