-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53388413, "Commander Gottoms, Swordmaster", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up \"Saber\" monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "saber" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
