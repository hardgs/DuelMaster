-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28990150, "Photon Cerberus", function(c)
  c:continuous{
    range = { "monster" },
    description = "During the turn this card was Normal Summoned, neither player can activate Trap Cards while this card is face-up on the field.",
    props = { "negate_traps" },
  }
end)
