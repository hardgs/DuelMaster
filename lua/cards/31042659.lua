-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31042659, "Supreme Sovereign Serpent of Golgonda", function(c)
  c:ignition{
    range = { "hand" },
    description = "While this card is in your hand or GY, if you control a face-up card in your Field Zone: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If \"Great Sand Sea - Gold Golgonda\" on the field would be destroyed by card effect, you can banish 1 monster from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
