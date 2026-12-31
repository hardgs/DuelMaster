-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87340664, "Atomic Firefly", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this face-up card on the field attacks or is attacked and it is destroyed as a result of battle, the player who destroyed it takes 1000 points of damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
