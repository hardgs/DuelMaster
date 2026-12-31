-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25131968, "Ken the Warrior Dragon", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the end of the Battle Phase: Return this card from the field to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase: You can Special Summon 1 \"Gen the Diamond Tiger\" from your hand or Deck to your opponent's field in Defense Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local pick = kit.pick(g, { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "gen the diamond tiger" }, kind = "monster" }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "defense" }) end
      end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned by the effect of \"Gen the Diamond Tiger\": Your opponent draws 2 cards, then they discard 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "opponent" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
