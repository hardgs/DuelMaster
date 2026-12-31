-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18658572, "Goblin Circus", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Reveal the bottom card of your Deck, then place it on the top of the Deck or banish it face-down.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
