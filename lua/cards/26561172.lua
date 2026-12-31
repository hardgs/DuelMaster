-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26561172, "Myutant Mutant", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Myutant\" card: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card, then banish 1 \"Myutant\" card from your hand or Deck; Special Summon 1 monster from your hand or Deck, based on the banished card, but lose LP equal to that Special Summoned monster's original ATK.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
