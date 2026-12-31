-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68597372, "Wind-Up Zenmaister", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Xyz Material attached to this card.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { isXyz = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card to target 1 face-up monster you control; change that face-up monster to face-down Defense Position, and if you do, during the End Phase of this turn, change it to face-up Attack Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
