-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29353756, "ZW - Eagle Claw", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent's Life Points are at least 2000 higher than yours, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 \"Utopia\" monster you control; equip this monster on the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 2000 ATK.",
    stat = { atk = 2000 },
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, while this card is equipped to a monster, when a Trap Card or Trap effect that was activated on your opponent's side of the field resolves, negate the effects of that card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
