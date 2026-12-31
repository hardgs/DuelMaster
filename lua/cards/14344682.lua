-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14344682, "Samurai Sword Baron", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select 1 Defense Position monster your opponent controls. Change it to face-up Attack Position.",
  }
end)
