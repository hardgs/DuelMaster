-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39900763, "Different Dimension Encounter", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "If both players have at least 1 banished monster that can be Special Summoned: Each player Special Summons 1 of their banished monsters in face-down Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
