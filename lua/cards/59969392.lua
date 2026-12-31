-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59969392, "Archfiend Zombie-Skull", function(c)
  c:continuous{
    range = { "monster" },
    description = "Zombie monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Zombie", kind = "monster" }, t, g) end,
  }
end)
