-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41090784, "Dai-sojo of the Ice Barrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card is Normal or Flip Summoned, it is changed to Defense Position. Face-up \"Ice Barrier\" monsters you control cannot be destroyed by Spell or Trap Card effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
