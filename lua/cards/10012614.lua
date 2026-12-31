-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10012614, "Banner of Courage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banner of Courage",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters you control gain 200 ATK during your Battle Phase only.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
