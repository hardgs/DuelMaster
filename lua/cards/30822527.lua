-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30822527, "Decode Talker Extended", function(c)
  c:continuous{
    range = { "monster" },
    description = "During your Battle Phase, if a monster this card points to is destroyed by battle or sent to the GY: This card can make a second attack during each Battle Phase this turn.",
    props = { "attack_twice" },
  }
end)
