-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77229910, "Morphtronic Forcefield", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation of a Spell or Trap Card that would destroy a face-up \"Morphtronic\" monster you control and destroy it. Add 1 \"Morphtronic\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "morphtronic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
