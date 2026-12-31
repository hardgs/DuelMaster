-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89883517, "Mistaken Accusation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent has more total cards in their hand and their side of the field than you do: Target 1 face-up card on the field; neither player can activate cards with that name, or their effects, for the rest of this Duel, except that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
