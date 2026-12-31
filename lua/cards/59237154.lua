-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59237154, "Shifting Shadows", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Once per turn, by paying 300 Life Points, rearrange the face-down Defense Position monsters in your Main Monster Zones, then return them in face-down Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
