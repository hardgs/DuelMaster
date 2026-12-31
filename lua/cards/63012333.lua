-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63012333, "Soul-Absorbing Bone Tower", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you control another Zombie-Type monster, your opponent cannot target this card for attacks.",
    props = { "cannot_be_targeted" },
  }
end)
