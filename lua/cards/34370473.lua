-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34370473, "Gryphon's Feather Duster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all Spell and Trap Cards on your side of the field. Increase your Life Points by the number of destroyed cards x 500 points.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 500 })
    end,
  }
end)
