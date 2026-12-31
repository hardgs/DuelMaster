-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46877100, "Scareclaw Acro", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand) to your Main Monster Zone, adjacent to a \"Scareclaw\" monster you control or in its column.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Your \"Scareclaw\" monsters in the Extra Monster Zone(s) gain 300 ATK for each Defense Position monster you control.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "scareclaw" }, kind = "monster" }, t, g) end,
  }
end)
