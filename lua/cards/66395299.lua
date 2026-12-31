-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66395299, "Doppelganger", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "When you take damage from the effect of a monster your opponent controls, inflict the same amount of damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
