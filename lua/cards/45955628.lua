-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45955628, "Catoblepas, Familiar of the Evil Eye", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Evil Eye\" Spell/Trap you control; once, until the end of the next turn, that card cannot be destroyed by your opponent's card effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "evil eye" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Evil Eye\" monster other than \"Catoblepas, Familiar of the Evil Eye\", while this card is in your GY: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "evil eye" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
