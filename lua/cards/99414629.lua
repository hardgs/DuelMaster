-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99414629, "Dinomorphia Brute", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Pay half your LP; destroy 1 \"Dinomorphia\" monster you control and 1 card your opponent controls. When your opponent activates a card or effect, while your LP are 2000 or less: You can banish this card from your GY; you take no effect damage from your opponent's card effects this turn.",
    condition = function(g) return g:lp(g.player) <= 2000 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
