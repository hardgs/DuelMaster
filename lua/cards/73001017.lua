-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73001017, "Silpheed", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed as a result of battle and sent to the Graveyard, your opponent discards 1 random card from their hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
