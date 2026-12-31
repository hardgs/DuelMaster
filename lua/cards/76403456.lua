-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76403456, "Power Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, when you would take battle damage from an opponent's attacking monster: Send 1 card from the top of your Deck to the Graveyard for every 500 damage (round up) you are about to take, also you take no battle damage from that battle.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
