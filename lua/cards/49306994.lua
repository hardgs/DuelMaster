-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49306994, "White Veil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While the equipped monster battles, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. When an attack is declared involving the equipped monster: Face-up Spell/Trap Cards your opponent controls have their effects negated until the end of the Damage Step (even if thi",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
