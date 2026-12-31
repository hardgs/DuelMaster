-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49980185, "Supernatural Regeneration", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during the End Phase. Gain 1000 Life Points for each Psychic-Type monster sent to the Graveyard this turn.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 1000, who = "me" })
    end,
  }
end)
