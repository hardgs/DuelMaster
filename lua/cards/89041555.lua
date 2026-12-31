-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89041555, "Blast Held by a Tribute", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When an opponent's monster that was Tribute Summoned declares an attack: Destroy as many face-up Attack Position monsters they control as possible, and if you do, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
