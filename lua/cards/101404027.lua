-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101404027, "Blue-Eyes Chaos MAXIMUM Dragon", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your hand; add 1 \"Neo Chaos Form\" from your Deck, GY, or banishment to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
