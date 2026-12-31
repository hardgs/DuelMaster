-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33784505, "Jar Robber", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Negate the effect of the \"Pot of Greed\" and draw 1 card from your Deck.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "pot of greed" } }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
