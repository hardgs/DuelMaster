-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2407147, "Laval Volcano Handmaiden", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent to the Graveyard, if you have a \"Laval\" monster in your Graveyard other than \"Laval Volcano Handmaiden\": You can send 1 \"Laval\" monster from your Deck to your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
