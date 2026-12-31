-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4914353, "Space Insulator", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters this card points to lose 800 ATK/DEF.",
    stat = { atk = -800, def = -800 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "When a Cyberse Link Monster is Link Summoned to your field, while this card is in the GY, except the turn this card was sent to the GY: You can Special Summon this card to your zone that monster points to, but it cannot be used as Link Material, also banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
