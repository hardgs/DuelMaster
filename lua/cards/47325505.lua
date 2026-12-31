-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47325505, "Fossil Dig", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 Level 6 or lower Dinosaur monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dinosaur", kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
