-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80032567, "Jurrac Giganoto", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up \"Jurrac\" monsters you control gain 200 ATK for each \"Jurrac\" monster in your Graveyard.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "jurrac" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
