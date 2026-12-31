-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83258273, "Robbin' Zombie", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your monster inflicts battle damage to your opponent: Send the top card of their Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
