-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90740329, "Taunt", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during your opponent's Main Phase 1; select 1 monster on your side of the field. While the selected card remains on the field, if your opponent attacks with a monster(s) this turn, they must select the selected monster as the attack target.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
