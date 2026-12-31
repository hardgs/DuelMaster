-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56790702, "D.D. Assault Carrier", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Cannot declare an attack unless you banish 1 card from your GY.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If exactly 3 of your cards are banished: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
