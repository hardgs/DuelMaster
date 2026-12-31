-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90502999, "Ground Collapse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 2 Main Monster Zones on the field. Neither player can use the selected zones. You cannot select a zone that is occupied by a Monster Card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
