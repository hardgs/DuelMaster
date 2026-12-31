-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33543890, "Drytron Beta Rastaban", function(c)
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 other \"Drytron\" monster, or 1 Ritual Monster, from your hand or field; Special Summon this card from your hand or GY in Defense Position, then you can return 1 of your banished \"Drytron\" monsters to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "drytron" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
