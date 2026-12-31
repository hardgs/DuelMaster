-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98093548, "Brotherhood of the Fire Fist - Elephant", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send 1 face-up \"Fire Formation\" Spell/Trap you control to the GY; Special Summon 1 \"Fire Fist\" monster from your hand, except \"Brotherhood of the Fire Fist - Elephant\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "fire formation" }, kind = "spelltrap", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fire fist" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Fire Formation\" Spell/Trap in your GY; shuffle it into the Deck, then, you can add 1 Level 5 or higher \"Fire Fist\" monster from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fire formation" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire fist" }, kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
