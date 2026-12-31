-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16828633, "Genex Spare", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if you control another \"Genex\" monster, you can make this card's name \"Genex Controller\" until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
