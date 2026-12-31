-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41142615, "The Cheerful Coffin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard up to 3 Monster Cards from your hand to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
