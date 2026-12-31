-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95472621, "Big Burn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card when your opponent activates a card that targets a monster in the Graveyard. Remove from play all monsters in both players' Graveyards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
