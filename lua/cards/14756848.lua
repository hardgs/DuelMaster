-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14756848, "Superheavy Samurai Thief", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have no Spell/Trap Cards in your Graveyard, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card, then activate 1 of these effects; \u{25cf} Destroy 1 card in your opponent's Spell & Trap Zone, then you can Set the destroyed Spell/Trap Card on your side of the field.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 card in your opponent's Pendulum Zone, then you can place the destroye" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
