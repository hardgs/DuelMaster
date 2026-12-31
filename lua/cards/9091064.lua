-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9091064, "Vanquish Soul Jiaolong", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you reveal a card(s) in your hand to activate a \"Vanquish Soul\" card or effect (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} FIRE: Change the battle position of 1 monster on the field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2 FIRE: Add 1 \"Vanquish Soul\" card from your Deck to your hand, except \"Vanquish" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
