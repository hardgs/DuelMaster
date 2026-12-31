-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74150658, "Talons of Shurilane", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles a monster, neither can be destroyed by that battle.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can target 1 Fiend or Illusion monster you control, except \"Talons of Shurilane\"; return it to the hand, and if you do, Special Summon this card from your hand.",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "talons of shurilane" }, race = "Fiend", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets your card(s) (Quick Effect): You can target 1 monster your opponent controls; return this card from the field to the hand, and if you do, destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
