-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15083728, "House of Adhesive Tape", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "If the DEF of a monster summoned by your opponent (excluding Special Summon) is 500 points or less, the monster is destroyed.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
