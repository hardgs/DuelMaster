-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96235944, "Void Breach", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Void Breach",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "\"Infernoid\" monsters you control gain 100 ATK for each of your banished \"Infernoid\" monsters. If you control no monsters, or all monsters you control are Fiend monsters: You can activate 1 of these effects; \u{25cf} Add 1 of your banished \"Infernoid\" monsters to your hand.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
