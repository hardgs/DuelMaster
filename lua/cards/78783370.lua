-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78783370, "Barrel Behind the Door", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only when a card's effect that would inflict damage to you is activated. Your opponent takes the damage instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
