-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72677437, "Vennominon the King of Poisonous Snakes", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by \"Venom Swamp\".",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Reptile-Type monster in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { race = "Reptile", kind = "monster" } }, g) end },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can banish 1 other Reptile-Type monster from your Graveyard; Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Reptile", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
