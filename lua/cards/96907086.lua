-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96907086, "Earthbound Whirlwind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control an \"Earthbound Immortal\" monster: Destroy all Spell and Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
