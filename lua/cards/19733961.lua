-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19733961, "Batteryman C", function(c)
  c:continuous{
    range = { "monster" },
    description = "If all \"Batteryman C\"(s) you control are in Attack Position, all Machine-Type monsters you control gain 500 ATK for each \"Batteryman C\" you control.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "batteryman c" }, race = "Machine", kind = "monster" }, t, g) end,
  }
end)
