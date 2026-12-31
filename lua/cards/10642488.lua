-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10642488, "Vic Viper T301", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an attack is declared involving your face-up monster and an opponent's monster: You can Special Summon this card from your hand or GY, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Other LIGHT Machine monsters you control gain 1200 ATK.",
    stat = { atk = 1200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Machine", attribute = "LIGHT", kind = "monster" }, t, g) end,
  }
end)
