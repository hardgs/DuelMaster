-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17313545, "Brain Golem", function(c)
  c:continuous{
    range = { "monster" },
    description = "Effects of face-up LIGHT monsters are negated. If this card destroys a LIGHT monster by battle, it can attack once again in a row.",
  }
end)
