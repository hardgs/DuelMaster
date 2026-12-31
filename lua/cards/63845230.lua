-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63845230, "Eater of Millions", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the start of the Damage Step, if this card battles an opponent's monster: You can banish that opponent's monster, face-down.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
