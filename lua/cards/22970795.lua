-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22970795, "Wightlord", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have \"Skull Servant\" or \"King of the Skull Servants\" in your GY: You can send this card from your hand or field to the GY; send cards from the top of your Deck to the GY, up to the number of \"Skull Servant\" and \"King of the Skull Servants\" in your GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY, then target 1 \"Skull Servant\" or \"King of the Skull Servants\" in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "skull servant", "king of the skull servants" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
