-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50486289, "Amazoness War Chief", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or only \"Amazoness\" monsters: You can Special Summon this card from your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Set 1 \"Amazoness\" Spell/Trap or 1 \"Polymerization\" directly from your Deck, also you can only attack with \"Amazoness\" monsters for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "amazoness", "polymerization" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
