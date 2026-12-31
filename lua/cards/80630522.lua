-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80630522, "Flower Cardian Paulownia", function(c)
  c:ignition{
    range = { "hand" },
    description = "While you control a Level 11 or lower \"Flower Cardian\" monster: You can Special Summon this card from your hand, also you cannot Normal or Special Summon monsters for the rest of this turn, except \"Flower Cardian\" monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "flower cardian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is targeted for an attack: You can negate the attack, end the Battle Phase, then draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
