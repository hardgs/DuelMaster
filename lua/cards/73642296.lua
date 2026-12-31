-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73642296, "Ghost Belle & Haunted Mansion", function(c)
  c:quick{
    range = { "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated that includes any of these effects (Quick Effect): You can discard this card; negate that activation.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
