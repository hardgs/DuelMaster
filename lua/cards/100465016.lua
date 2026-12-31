-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465016, "White Nightmare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your WATER monsters with 3000 or more ATK can make up to 2 attacks on monsters during each Battle Phase. You can send any number of WATER monsters from your hand to the GY; WATER monsters you control gain 500 ATK for each monster sent to the GY this way for the rest of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY: You can Special Summon 1 WATER monster from your GY in Defense Position, and if you do, it is treated as a Tuner.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
