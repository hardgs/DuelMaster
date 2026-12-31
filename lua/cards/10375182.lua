-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10375182, "Command Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Warrior monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "monster" }, t, g) end,
  }
end)
