-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84677654, "BIG Win!?", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare a Level between 1 and 12; each player tosses a coin, and if both are Heads, the Levels of all face-up monsters you currently control become the declared Level. If both are tails, you lose Life Points equal to the declared Level x 500.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
