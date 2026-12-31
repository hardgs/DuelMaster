-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56769674, "DNA Transplant", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by declaring 1 monster Attribute. All face-up monsters become that Attribute.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
