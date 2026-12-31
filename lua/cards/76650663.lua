-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76650663, "Ally of Justice Nullfier", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any LIGHT monster that has battled this card has its effects negated (starting after damage calculation).",
  }
end)
