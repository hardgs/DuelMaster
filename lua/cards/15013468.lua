-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15013468, "Andro Sphinx", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 500 Life Points to Special Summon this card when \"Pyramid of Light\" is on the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
