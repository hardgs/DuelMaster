-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74701381, "DNA Surgery", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by declaring 1 Monster Type. All face-up monsters on the field become that Type.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
