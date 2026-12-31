-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23935886, "Draco Masters of the Tenyi", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with an Effect Monster.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no other Effect Monsters: You can destroy Effect Monsters your opponent controls, up to the number of non-Effect Monsters you control and/or in your GY.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
