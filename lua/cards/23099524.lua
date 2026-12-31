-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23099524, "Pharaonic Advent", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 1 monster; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 Fairy, Fiend, or Reptile monster; add 1 Continuous Trap from your Deck to your hand, also you cannot Special Summon monsters for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
