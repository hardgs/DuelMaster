-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74665651, "Dream Mirror of Joy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can banish this card; activate 1 \"Dream Mirror of Terror\" directly from your hand or Deck. \"Dream Mirror\" monsters you control cannot be targeted by your opponent's card effects, or their monsters' attacks, except your \"Dream Mirror\" monster(s) with the highest Level. This ",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
