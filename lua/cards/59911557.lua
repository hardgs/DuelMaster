-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59911557, "Gogogo Goram", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Change the battle position of this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
