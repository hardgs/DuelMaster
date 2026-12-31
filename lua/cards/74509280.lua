-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74509280, "Malefic Parallel Gear", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When using this card as a Synchro Material Monster, the other Synchro Material Monster is 1 \"Malefic\" monster in your hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
