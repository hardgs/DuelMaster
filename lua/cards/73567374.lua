-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73567374, "Unleash Your Power!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "All Gemini Monsters that were on your side of the field when this card was activated are treated as Effect Monsters, and gain their effect(s). During the End Phase of this turn, Set all monsters affected by this card's effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
