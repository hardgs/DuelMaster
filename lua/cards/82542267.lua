-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82542267, "Gravedigger Ghoul", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select up to 2 Monster Card(s) from your opponent's Graveyard. Remove the selected card(s) from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
