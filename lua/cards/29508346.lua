-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29508346, "Arrivalrivals", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the Battle Phase: Immediately after this effect resolves, Normal Summon 1 monster. You can only activate 1 \"Arrivalrivals\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
