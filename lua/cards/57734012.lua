-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57734012, "Rank-Up-Magic - The Seventh One", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "To activate this card, you must draw it for your normal draw in your Draw Phase, reveal it, and keep it revealed until the start of Main Phase 1. At the start of your Main Phase 1 that same turn, you can: Special Summon, from your Extra Deck or Graveyard, 1 monster that has a number between \"Number ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
