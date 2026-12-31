-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10537981, "Return Soul", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during the End Phase. You can return up to 3 monsters destroyed this turn from the Graveyard to their owners' Decks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
