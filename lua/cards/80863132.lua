-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80863132, "Muko", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when an effect of drawing card(s) is activated. Both players see the cards drawn by the effect and discard them all to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
