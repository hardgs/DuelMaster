-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79856792, "Rainbow Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "This card cannot activate the following effects the turn it is Special Summoned.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can send all face-up \"Crystal Beast\" monsters you control to the GY; this card gains 1000 ATK for each monster sent to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "crystal beast" }, race = "Beast", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish all \"Crystal Beast\" monsters from your GY; shuffle all cards on the field into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
