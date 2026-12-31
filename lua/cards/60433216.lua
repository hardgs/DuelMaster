-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60433216, "King Scarlet", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a \"Red Dragon Archfiend\" monster you control battles, during damage calculation: Make that monster you control unable to be destroyed by that battle, and if you do, Special Summon this card as a Normal Monster (Fiend-Type/Tuner/FIRE/Level 1/ATK 0/DEF 0). (This card is also still a Trap Card.)",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
