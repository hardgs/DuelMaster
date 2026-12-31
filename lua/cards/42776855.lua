-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42776855, "Follow Wing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by targeting 1 Synchro Monster you control; it cannot be destroyed by battle or your opponent's card effects. At the start of the Damage Step, if it battles an opponent's Level 5 or higher monster: You can destroy that opponent's monster, and if you do, the targeted Synchro Monste",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
