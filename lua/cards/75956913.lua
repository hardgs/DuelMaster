-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75956913, "Gagaga Utopic Tactics", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "\"Utopia\" and \"Utopic\" Xyz Monsters you control whose original Attribute is LIGHT cannot be destroyed by card effects, also your opponent cannot target them with card effects. You can declare a Level from 1 to 12, then target 2 face-up monsters you control, including a \"Gagaga\" monster; they become t",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "utopia", "utopic" }, attribute = "LIGHT", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
