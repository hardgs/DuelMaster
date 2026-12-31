-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54326448, "Flamvell Archer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can Tribute 1 face-up Pyro-Type monster you control to have all \"Flamvell\" monsters on the field gain 800 ATK until the End Phase.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "flamvell" }, race = "Pyro", kind = "monster", faceUp = true }, t, g) end,
  }
end)
