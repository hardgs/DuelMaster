-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93889755, "Crass Clown", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is changed from Defense Position to Attack Position, return 1 monster on your opponent's side of the field to the owner's hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
