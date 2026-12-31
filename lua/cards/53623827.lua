-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53623827, "Top Runner", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up Synchro Monsters you control gain 600 ATK.",
    stat = { atk = 600 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isSynchro = true, faceUp = true }, t, g) end,
  }
end)
