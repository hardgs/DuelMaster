-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44663232, "Ghost Fairy Elfobia", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn: You can reveal 1 WIND monster in your hand; until the end of your opponent's next Main Phase 1, monsters with a Level higher than the revealed monster cannot activate their effects.",
  }
end)
