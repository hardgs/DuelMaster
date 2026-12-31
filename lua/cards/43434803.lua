-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43434803, "The Shallow Grave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player targets 1 monster in their own GY; each player Special Summons the target from their GY in face-down Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
