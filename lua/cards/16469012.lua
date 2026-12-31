-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16469012, "Teva", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "When this card is Tribute Summoned successfully, your opponent cannot declare an attack during his/her next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
