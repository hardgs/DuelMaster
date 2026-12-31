-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55343303, "Icejade Cradle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Icejade\" monster from your Deck to your hand with a different name from the cards you control or in your GY.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "icejade" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
