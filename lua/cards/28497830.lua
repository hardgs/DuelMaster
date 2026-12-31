-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28497830, "Gold Pride - Pin Baller", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned: You can equip face-up monsters your opponent controls to it, up to the number of Fusion Materials used.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
