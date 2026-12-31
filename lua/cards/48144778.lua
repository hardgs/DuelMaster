-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48144778, "Infernity Conjurer", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have no cards in your hand, monsters your opponent controls lose 800 ATK.",
    stat = { atk = -800 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While you have no cards in your hand and this card is in your GY: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return #g:hand(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
