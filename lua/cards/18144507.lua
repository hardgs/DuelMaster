-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18144507, "Harpie's Feather Duster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all Spell and Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
