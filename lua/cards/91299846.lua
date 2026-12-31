-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91299846, "The Weather Painter Thunder", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 face-up Continuous Spell/Trap you control to the GY; place 1 \"The Weather\" Spell/Trap from your Deck face-up in your Spell & Trap Zone.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "spelltrap", isContinuous = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase of the turn after this card was banished from the field to activate a \"The Weather\" card's effect: You can Special Summon this banished card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
