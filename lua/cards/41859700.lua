-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41859700, "Burning Algae", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard, increase your opponent's Life Points by 1000 points.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
