-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53932291, "Speedroid Taketomborg", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a WIND monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; Special Summon 1 \"Speedroid\" Tuner monster from your Deck, also you cannot Special Summon monsters for the rest of this turn, except WIND monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "speedroid" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
