-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39019325, "Order to Smash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Level 2 or lower non-Token Normal Monster you control; Tribute that Normal Monster, and if you do, destroy up to 2 Spells/Traps your opponent controls.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", levelMax = 2, isNormal = true, notToken = true, isToken = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
