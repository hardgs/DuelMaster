-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50893987, "Gladiator Beast Tygerius", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned by the effect of a \"Gladiator Beast\" monster, you can discard 1 \"Gladiator Beast\" card to add 1 \"Gladiator Beast\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" } })
    end,
  }
end)
