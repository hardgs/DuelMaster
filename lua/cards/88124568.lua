-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88124568, "SPYRAL Double Agent", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a \"SPYRAL\" card on your field or in your GY: You can Special Summon this card from your hand to your opponent's field in Defense Position (but it cannot be Tributed, nor be used as material for a Fusion, Synchro, Xyz, or Link Summon), then both players reveal the top card of their Deck.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All \"SPYRAL\" monsters on the field gain 500 ATK, also \"SPYRAL Super Agent\" on the field can attack directly.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "spyral", "spyral super agent" }, kind = "monster" }, t, g) end,
  }
end)
