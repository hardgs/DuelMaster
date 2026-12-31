-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11678191, "Protective Soul Ailin", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can equip this card to an \"Indomitable Fighter Lei Lei\" you control, OR unequip it to Special Summon this card in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
