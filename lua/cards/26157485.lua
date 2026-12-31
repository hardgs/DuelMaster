-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26157485, "Iron Chain Blaster", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can send 1 \"Iron Chain\" monster you control to the Graveyard to inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "iron chain" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
