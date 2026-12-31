-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14878871, "Rescue Cat", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this card to the GY; Special Summon 2 Level 3 or lower Beast monsters from your Deck, but their effects are negated, also they are destroyed during the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast", kind = "monster", levelMax = 3 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
