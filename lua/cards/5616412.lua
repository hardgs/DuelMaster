-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5616412, "Destruction Punch", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If the ATK of an attacking monster your opponent controls is lower than the DEF of the attacked Defense Position monster you control, destroy the attacking monster at the end of the Damage Step. (Damage calculation is applied normally.)",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
