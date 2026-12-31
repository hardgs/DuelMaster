-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27911549, "Parasite Paracide", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Put this card face-up in your opponent's Deck and shuffle it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
