-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92895501, "Vanquish Soul Heavy Borger", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can target 1 non-Machine \"Vanquish Soul\" monster you control; return it to the hand, and if you do, Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "vanquish soul" }, race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} DARK: Draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "EARTH & FIRE: Inflict 1500 damage to your opponent." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 1500, who = "opponent" })
      end
    end,
  }
end)
