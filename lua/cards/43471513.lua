-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43471513, "Convex Knight", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Machine monster is on the field and this card is in your hand: You can Special Summon this card in Defense Position, then you can make this card's Level become the Level/Rank of 1 Machine monster on the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send 1 EARTH Machine monster from your Deck to the GY, then until the end of this turn, this card gains ATK equal to the Level of the monster sent to the GY x 100.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
