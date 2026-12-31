-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8062132, "Vennominaga the Deity of Poisonous Snakes", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Reptile-Type monster in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { race = "Reptile", kind = "monster" } }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted by, and is unaffected by, Spell/Trap effects and other Effect Monsters' effects.",
    props = { "cannot_be_targeted" },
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
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent: Place 1 Hyper-Venom Counter on it.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
