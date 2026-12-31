-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86132414, "Abyss of the Sacred Beasts", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can send 3 face-up \"Abyss of the Sacred Beasts\" you control to the GY, including this card, then target 1 face-up monster your opponent controls; change it to face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 3, filter = { names = { "abyss of the sacred beasts" }, faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    description = "During your opponent's End Phase, if this card is in your GY: You can place this card on the bottom of the Deck.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
