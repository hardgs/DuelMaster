-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52675689, "Invitation to a Dark Sleep", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this monster is summoned (excluding Special Summon), select 1 of your opponent's monsters. As long as this card remains face-up on the field, the selected monster cannot attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
