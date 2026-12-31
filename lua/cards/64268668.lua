-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64268668, "Cyber Ogre", function(c)
  c:continuous{
    range = { "monster" },
    description = "By discarding this card from your hand to the Graveyard, negate 1 battle involving a \"Cyber Ogre\" on your side of the field, and it gains 2000 ATK until the end of its next battle.",
    stat = { atk = 2000 },
  }
end)
