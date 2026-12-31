-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61622107, "Bubble Crash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This card can only be activated when any player has 6 or more cards on the field and/or in their hand. The player(s) then select and send cards to their respective Graveyards until the amount remaining on the field and in their hand is 5.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
