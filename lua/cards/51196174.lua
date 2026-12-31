-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51196174, "The Calculator", function(c)
  c:continuous{
    range = { "monster" },
    description = "The ATK of this card is the combined Levels of all face-up monsters you control x 300.",
  }
end)
