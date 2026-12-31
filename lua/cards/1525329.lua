-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1525329, "The Hunter with 7 Weapons", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, declare 1 Type of monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
