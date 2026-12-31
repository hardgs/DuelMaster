-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45337544, "Heroic Envoy", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Heroic\" monster from your Deck to your hand. If your LP are 500 or less: You can banish this card from your GY, then target 1 \"Heroic\" card in your GY; add it to your hand.",
    condition = function(g) return g:lp(g.player) <= 500 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "heroic" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
