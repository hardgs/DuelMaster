-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70261145, "Naturia Tulip", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control this face-up card, each time your opponent activates a Spell or Trap Card, all face-up \"Naturia\" monsters you control gain 500 ATK until the End Phase.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "naturia" }, kind = "spell", faceUp = true }, t, g) end,
  }
end)
