-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82197831, "Rampaging Smashtank Rhynosaber", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard any number of cards; this card gains 700 ATK for each card discarded.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the end of the Battle Phase, if this card battled: You can send this card to the GY; Special Summon monsters from your GY whose total Levels equal 7, except \"Rampaging Smashtank Rhynosaber\", but their effects are negated.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "rampaging smashtank rhynosaber" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
