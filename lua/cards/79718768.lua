-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79718768, "Out of the Blue", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy this card if your opponent activates a card or effect that targets a card(s) in the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed by this effect and sent to the Graveyard, your opponent shuffles all cards in their Graveyard into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
