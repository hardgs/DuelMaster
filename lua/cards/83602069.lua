-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83602069, "Comrade Swordsman of Landstar", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Warrior-Type monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "monster" }, t, g) end,
  }
end)
