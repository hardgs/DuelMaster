-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62015408, "Ghost Reaper & Winter Cherries", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do (Quick Effect): You can discard this card; reveal 1 card in your Extra Deck, then look at your opponent's Extra Deck, also banish all cards in their Extra Deck with the same name as that revealed card.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
