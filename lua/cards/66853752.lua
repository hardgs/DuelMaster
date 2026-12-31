-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66853752, "Fishborg Launcher", function(c)
  c:ignition{
    range = { "grave" },
    description = "If you have a monster(s) in your Graveyard other than \"Fishborg Launcher\", and all of them are WATER: You can Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you do, banish it when it leaves the field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
