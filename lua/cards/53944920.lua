-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53944920, "Genex Furnace", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you control a face-up \"Genex Controller\", you can Normal Summon this card without Tributing.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
