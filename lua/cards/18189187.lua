-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18189187, "Neiroy, the Dream Mirror Disciple", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Dream Mirror\" monster(s) is on the field: You can Special Summon this card from your hand, then, you can make this card become DARK.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned by the effect of a \"Dream Mirror\" monster: Activate this effect; if \"Dream Mirror of Joy\" is on the field, you can return 1 Spell/Trap your opponent controls to the hand, also, after that, if \"Dream Mirror of Terror\" is on the field, draw 1 card, then shuffle 1 card ",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
