-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15943341, "Magical Cylinders", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Set 1 \"Magic Cylinder\" directly from your Deck or GY. If Set from the Deck, it can be activated this turn. When you activate \"Magic Cylinder\": You can banish this card from your GY; double that damage inflicted to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
