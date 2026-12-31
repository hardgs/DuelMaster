-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89698120, "Tactical Espionage Expert", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned successfully, no Trap Cards can be activated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
