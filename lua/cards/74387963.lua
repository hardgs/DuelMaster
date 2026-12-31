-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74387963, "D/D Extra Surveyor", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Monster Card(s) your opponent controls is destroyed by battle or card effect: You can target 1 \"D/D/D\" monster you control; banish 2 cards from your Pendulum Zones, and if you do, that monster can make a second attack during each Battle Phase this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "d/d/d" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; add 1 face-up \"D/D\" Pendulum Monster from your Extra Deck to your hand, except \"D/D Extra Surveyor\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can banish the top cards of your opponent's Deck equal to the number of face-up Pendulum Monsters in their Extra Deck, then you can make 1 \"D/D\" monster you control gain 200 ATK for each card banished.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "d/d" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
