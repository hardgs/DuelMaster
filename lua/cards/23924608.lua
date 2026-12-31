-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23924608, "Heavy Storm Duster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target up to 2 Spells/Traps on the field; destroy them. You cannot conduct your Battle Phase the turn you activate this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
