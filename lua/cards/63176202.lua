-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63176202, "Great Shogun Shien", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control 2 or more face-up \"Six Samurai\" monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy a face-up \"Six Samurai\" monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "six samurai" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
