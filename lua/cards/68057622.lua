-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68057622, "Continuous Destruction Punch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If the DEF of the attacked Defense Position monster on your side of the field is higher than the ATK of the attacking monster on your opponent's side of the field, destroy the attacking monster. Damage calculation is applied normally.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
