-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85519211, "Minefield Eruption", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 1000 damage to your opponent for each face-up \"Mine Golem\" on your side of the field. After that, destroy all face-up \"Mine Golem\"(s) on your side of the field.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "mine golem" }, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
