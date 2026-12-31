-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1259915, "Sacred Beasts Thunderclap", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can place 2 \"Sacred Beasts Thunderclap\" from your hand, Deck, and/or GY, face-up on your field, then you can reveal 1 Level 10 \"Sacred Beast\" monster in your hand, then place 1 \"Fallen Paradise of the Sacred Beasts\" from your Deck, face-up in your Field Zone.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's End Phase, if this card is in your GY: You can add this card to your hand.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
