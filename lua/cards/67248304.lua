-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67248304, "Reverse Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: Change as many other monsters on the field as possible to face-down Defense Position, then, return as many face-up Spells/Traps as possible from the field to the hand, then, each player can Set Spells/Traps from their hand, up to the number returned to their own hand by this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
