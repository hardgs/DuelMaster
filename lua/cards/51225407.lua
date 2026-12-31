-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51225407, "Mayakashi Winter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Mayakashi Winter",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Monsters your opponent controls lose 100 ATK/DEF for each \"Mayakashi\" monster with a different name in your GY.",
    stat = { atk = -100, def = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "mayakashi" }, kind = "monster" }, t, g) end,
  }
end)
