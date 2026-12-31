-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8951260, "Respect Play", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During their respective turns, each player must show their opponent their hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
