-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69537999, "Blaze Accelerator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can target 1 monster your opponent controls; send 1 Pyro-Type monster with 500 or less ATK from your hand to the Graveyard, and if you do, destroy that target. You cannot declare an attack during the turn you activate this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Pyro", kind = "monster", atkMax = 500 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
