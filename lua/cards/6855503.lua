-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6855503, "Masquerade the Blazing Dragon", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a Ritual, Fusion, Synchro, Xyz, or Link Monster, while this card is in your GY (Quick Effect): You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = { kind = "monster", isRitual = true } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
