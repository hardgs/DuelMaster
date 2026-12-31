-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40172183, "Narrow Pass", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This card can only be activated when both players have 2 monsters or less on their respective sides of the field. Both players can only Normal Summon up to 2 additional monsters on their sides of the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
