-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55401221, "Batteryman D", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot select a Thunder-Type monster you control as an attack target (except \"Batteryman D\").",
  }
end)
