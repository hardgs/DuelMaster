-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27407330, "Lightray Grepher", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by discarding 1 Level 5 or higher LIGHT monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 LIGHT monster; banish 1 LIGHT monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
