-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94681654, "Raptor Wing Strike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle 1 \"Blackwing\" monster you control into the Main Deck; add 1 \"Blackwing\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blackwing" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
