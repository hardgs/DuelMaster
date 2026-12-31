-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77561728, "Disturbance Strategy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent shuffles their entire hand into the Deck, then draws the same number of cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
