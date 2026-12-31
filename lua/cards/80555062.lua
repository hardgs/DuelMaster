-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80555062, "Bujingi Warg", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is in face-up Defense Position, other \"Bujin\" monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "bujin" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
