-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53485634, "Red-Eyes Retro Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a Level 7 or lower \"Red-Eyes\" monster(s) you control is destroyed by your opponent's attack or card effect and sent to your GY, while this card is in your hand: You can Special Summon this card in Defense Position, and if you do, Special Summon as many of those destroyed monsters as possible in t",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; you can Normal Summon 1 \"Red-Eyes\" monster during your Main Phase this turn in addition to your Normal Summon/Set.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
