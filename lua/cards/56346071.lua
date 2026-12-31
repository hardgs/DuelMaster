-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56346071, "Totem Five", function(c)
  c:ignition{
    range = { "monster" },
    description = "If 5 monsters are Special Summoned at the same time, including this card: Destroy as many cards your opponent controls as possible, and if you do, inflict 500 damage to your opponent for each card destroyed.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
