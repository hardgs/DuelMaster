-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96381979, "Brotherhood of the Fire Fist - Tiger King", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "When this card is Xyz Summoned: You can Set 1 \"Fire Formation\" Spell/Trap directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; negate the effects of all face-up Effect Monsters currently on the field, except Beast-Warriors, until the end of your opponent's turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the GY: You can send 3 \"Fire Formation\" Spells/Traps you control to the GY; Special Summon 2 Level 4 or lower Beast-Warrior monsters with the same ATK from your Deck, in face-up Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 3, filter = { names = { "fire formation" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast-Warrior", kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
