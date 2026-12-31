-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93437091, "Bingo Machine, Go!!!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 3 cards from your Deck that each meets at least 1 of the criteria listed below, your opponent randomly picks 1 for you to add to your hand, and you shuffle the rest into your Deck. You can only activate 1 \"Bingo Machine, Go!!!\" per turn.\n\u{25cf} \"Blue-Eyes\" monster\n\u{25cf} Spell/Trap that specifically li",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
