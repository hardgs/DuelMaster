-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50527144, "Ghostrick Vanish", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Ghostrick Vanish",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Reveal 1 \"Ghostrick\" monster in your hand; this turn, \"Ghostrick\" cards you control, and face-down Defense Position monsters you control, cannot be targeted by, or be destroyed by, card effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "ghostrick" }, kind = "monster", faceUp = false }, t, g) end,
  }
end)
