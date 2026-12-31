-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56897896, "Mono Synchron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When using this card as Synchro Material, the other Synchro Material(s) must be Level 4 or lower Warrior or Machine-Type monsters, and they are treated as Level 1.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
