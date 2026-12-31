-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61757117, "Divine Grace - Northwemko", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "When this card is Ritual Summoned, select a number of face-up cards on the field (except this card), up to the number of monsters you used for the Ritual Summon.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While any of the selected cards are face-up on the field, this card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
end)
