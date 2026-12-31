-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33725271, "Volcanic Recharge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Return up to 3 \"Volcanic\" Monster Cards from your Graveyard to your Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
