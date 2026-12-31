-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8083925, "Live\u{2606}Twin Home", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card; Special Summon 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster from your Deck, also for the rest of this turn after this card resolves, you cannot Special Summon monsters from the Extra Deck, except \"Evil\u{2605}Twin\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ki-sikil", "lil-la" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
