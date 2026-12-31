-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15935204, "Storm Caller", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed by a card effect, this card's controller takes damage equal to its original ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
