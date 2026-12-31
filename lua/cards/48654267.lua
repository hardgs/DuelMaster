-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48654267, "Supreme King Z-ARC - Synchro Universe", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 \"Supreme King Dragon\" or \"Supreme King Gate\" Pendulum Monster; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "supreme king dragon", "supreme king gate" }, race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "After damage calculation, if this card destroyed an opponent's monster by battle, OR when this card inflicts battle damage to your opponent: You can Special Summon up to 2 \"Supreme King Dragon\" monsters from your Deck, Extra Deck, and/or GY in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "supreme king dragon" }, race = "Dragon", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
