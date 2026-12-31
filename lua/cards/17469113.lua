-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17469113, "Avida, Rebuilder of Worlds", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Shuffle all other monsters that are banished, on the field, and in the GYs into the Decks.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
