-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21565445, "Neptabyss, the Atlantean Prince", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Atlantean\" monster from your Deck to the Graveyard, except \"Neptabyss, the Atlantean Prince\"; add 1 \"Atlantean\" card from your Deck to your hand, except \"Neptabyss, the Atlantean Prince\".",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "atlantean" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "atlantean" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the Graveyard to activate a WATER monster's effect: Target 1 \"Atlantean\" monster in your Graveyard, except \"Neptabyss, the Atlantean Prince\"; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "atlantean", "neptabyss, the atlantean prince" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
