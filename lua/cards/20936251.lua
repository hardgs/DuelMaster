-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20936251, "Numeron Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"Numerounius\" monster: Destroy as many Spells/Traps your opponent controls as possible (min. 1), and if you do, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
