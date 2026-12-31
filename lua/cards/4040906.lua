-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4040906, "Invincible Rocket Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "hand" },
    description = "You can send 1 Spell/Trap that mentions \"Dark Time Wizard\" from your Deck to the GY; Special Summon this card from your hand, then you can make 1 monster your opponent controls lose 1500 ATK, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion Monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "dark time wizard" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = -1500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack: You can add 1 Level 4 Warrior monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
