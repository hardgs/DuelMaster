-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94773007, "Jirai Gumo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: Toss a coin and call it. If you call it wrong, lose half your Life Points.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
