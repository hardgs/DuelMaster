-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77600660, "Psychic Emperor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Normal or Special Summoned, gain 500 Life Points for each Psychic-Type monster in your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 500, who = "me" })
    end,
  }
end)
