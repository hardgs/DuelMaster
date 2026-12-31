-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17722185, "Invincibility Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per turn: You can banish 1 face-up Ritual, Fusion, Synchro, Xyz, Pendulum, or Link Monster you control; this turn, the effects of monsters with the same card type as that banished monster (Ritual, Fusion, Synchro, Xyz, Pendulum, or Link) are negated.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { isRitual = true, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
