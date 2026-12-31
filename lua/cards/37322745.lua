-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37322745, "Naturia Forest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you negate the activation of a card your opponent controls, you can add 1 Level 3 or lower \"Naturia\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "naturia" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
