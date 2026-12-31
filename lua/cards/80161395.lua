-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80161395, "Mystik Wok", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 monster. Select either its ATK or DEF and gain that many Life Points.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
