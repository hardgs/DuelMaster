-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38505587, "Moremarshmallon", function(c)
  c:ignition{
    range = { "monster" },
    description = "While you control \"Shining Sarcophagus\", this card cannot be destroyed by battle, also your opponent's monsters cannot target monsters for attacks, except this one.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During your opponent's turn, if you control \"Shining Sarcophagus\" (Quick Effect): You can Special Summon this card from your hand.",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by card effect: You can Special Summon 1 \"Moremarshmallon\" from your hand, Deck, GY, or banishment, except this card, and if you do, inflict 1000 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "moremarshmallon" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
