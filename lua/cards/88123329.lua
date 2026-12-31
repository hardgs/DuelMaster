-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88123329, "Spiritual Beast Rampengu", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Ritual Beast\" monster from your Extra Deck and send 1 \"Ritual Beast\" monster with the same Type as that monster from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
