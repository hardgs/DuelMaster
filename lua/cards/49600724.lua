-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49600724, "Crevice Into the Different Dimension", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 1 Attribute and select a total of 2 monsters with that Attribute from the Graveyards. Remove those monsters from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
