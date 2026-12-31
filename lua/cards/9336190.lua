-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9336190, "The Phantom Knights of Mist Claws", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 of your banished \"The Phantom Knights\" monsters; add it to your hand. When an opponent's monster declares a direct attack while this card is in your GY: You can target 1 Level 4 or lower \"The Phantom Knights\" monster in your GY; Special Summon that monster, and if you do, Special Summon thi",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "the phantom knights" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
