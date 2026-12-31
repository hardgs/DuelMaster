-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24435369, "Mermaid Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "While \"Umi\" is face-up on the field, this card can attack twice during the same Battle Phase.",
    props = { "attack_twice" },
  }
end)
