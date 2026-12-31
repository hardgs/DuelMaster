-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24623598, "Disappear", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove from play 1 card from your opponent's Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
