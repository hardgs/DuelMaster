-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52589809, "Wandering King Wildwind", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a Fiend-Type Tuner with 1500 or less ATK, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard; add 1 Fiend-Type Tuner with 1500 or less ATK from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", atkMax = 1500, isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
