-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72426662, "Demise, King of Armageddon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 2000 LP; destroy all other cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
