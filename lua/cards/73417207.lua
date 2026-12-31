-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73417207, "Mara of the Nordic Alfar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When using this card as Synchro Material, the other Synchro Materials must be 2 \"Nordic\" monsters in your hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
