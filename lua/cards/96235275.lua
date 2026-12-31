-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96235275, "Jain, Lightsworn Paladin", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks an opponent's monster, it gains 300 ATK during the Damage Step only.",
    stat = { atk = 300 },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Send the top 2 cards of your Deck to the Graveyard.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 2 })
    end,
  }
end)
