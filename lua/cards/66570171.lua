-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66570171, "Necroworld Banshee", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your field or GY; activate 1 \"Zombie World\" from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
