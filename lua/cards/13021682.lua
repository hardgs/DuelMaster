-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13021682, "Starjunk Synchron", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If this card is in your hand: You can target 1 Level 2 or lower monster in your GY; Special Summon this card, and if you do, Special Summon that monster, but negate its effects, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", levelMax = 2 } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; this turn, no \"Junk Warrior\" you control can be destroyed by your opponent's card effects.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
