-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93260132, "Spell Shattering Arrow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy as many face-up Spells your opponent controls as possible, and if you do, inflict 500 damage to your opponent for each.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
