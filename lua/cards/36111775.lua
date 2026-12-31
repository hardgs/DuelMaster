-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36111775, "Pendulum Halt", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 3 or more face-up Pendulum Monsters with different names in your Extra Deck: Draw 2 cards. You cannot add cards from the Deck to your hand for the rest of this turn after this card resolves.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
