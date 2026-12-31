-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60866277, "Earthshaker", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 2 Monster Card Attributes. Your opponent then selects 1 of the 2 Attributes and destroys all face-up monsters with that Attribute on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
