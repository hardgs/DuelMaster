-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9342162, "Cagna, Malebranche of the Burning Abyss", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you control a monster that is not a \"Burning Abyss\" monster, destroy this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control no Spell/Trap Cards: You can Special Summon this card from your h", "If this card is sent to the Graveyard: You can send 1 \"Burning Abyss\" Spell/Trap" }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "burning abyss" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
