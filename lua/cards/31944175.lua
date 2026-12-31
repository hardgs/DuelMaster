-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31944175, "Threshold Borg", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no monsters, you can Special Summon this card (from your hand) by discarding 1 Cyberse monster.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
