-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41978142, "Mist Valley Executor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, return all face-up Spell and Trap Cards on the field to their owners' hands.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
