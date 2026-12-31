-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49885567, "Spiritual Beast Cannahawk", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Ritual Beast\" card from your Deck, face-up.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "ritual beast" }, race = "Beast", isRitual = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
