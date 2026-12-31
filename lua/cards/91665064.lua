-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91665064, "Security Block", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Cyberse monster on the field; this turn, neither player takes battle damage, also that monster cannot be destroyed by battle.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Cyberse", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
