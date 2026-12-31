-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32289031, "Tellarknight Constellar Delteros", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; add 1 \"tellarknight\" or \"Constellar\" monster from your Deck to your hand, then immediately after this effect resolves, you can Normal Summon 1 LIGHT monster.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tellarknight", "constellar" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY, except from the field: You can Special Summon 1 \"tellarknight\" or \"Constellar\" monster from your hand or banishment.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "banished", "hand" }, filter = { names = { "tellarknight", "constellar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
