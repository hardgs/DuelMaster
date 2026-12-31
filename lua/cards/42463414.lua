-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42463414, "Spined Gillman", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Fish, Sea Serpent, and Aqua-Type monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Sea Serpent", kind = "monster" }, t, g) end,
  }
end)
