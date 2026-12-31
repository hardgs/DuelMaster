-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95443805, "Mist Valley Shaman", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can return 1 other monster you control to the hand, to have this card gain 500 ATK until the End Phase.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
