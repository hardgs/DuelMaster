-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89567993, "Amazoness Trainee", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: It gains 200 ATK.",
    stat = { atk = 200 },
  }
end)
