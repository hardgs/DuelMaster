-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38527680, "Union Activation", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 LIGHT Machine Normal or Union monster from your hand or Deck to the GY and add 1 LIGHT Machine monster with the same ATK but a different original name from your Deck to your hand. If you Special Summon 3 LIGHT Machine monsters at the same time, while this card is in your GY: You can banish th",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMin = 3000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
