-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73599290, "Soul Drain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by paying 1000 LP. Monsters that are banished, as well as monsters in the GY, cannot activate their effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
