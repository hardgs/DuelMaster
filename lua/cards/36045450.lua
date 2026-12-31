-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36045450, "Magicians Unite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 2 or more Attack Position Spellcaster monsters: Target 1 of them; its ATK becomes 3000 until the end of this turn, also for the rest of this turn after this card resolves, other Spellcaster monsters you control cannot attack.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 3000 })
    end,
  }
end)
