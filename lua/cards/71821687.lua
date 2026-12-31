-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71821687, "Ascator, Dawnwalker", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; Special Summon this card from your hand in Defense Position, then you can Special Summon 1 \"Fire Ant Ascator\" from your hand or Deck.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "fire ant ascator" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
