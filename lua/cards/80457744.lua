-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80457744, "Boost Warrior", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a face-up Tuner monster, you can Special Summon this card from your hand in face-up Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All Warrior-Type monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "monster" }, t, g) end,
  }
end)
