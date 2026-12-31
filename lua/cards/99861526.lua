-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99861526, "Submarineroid", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly, but when it does so using this effect, the battle damage inflicted to your opponent is the original ATK of this card.",
    props = { "direct_attack" },
  }
end)
