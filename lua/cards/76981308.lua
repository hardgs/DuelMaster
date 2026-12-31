-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76981308, "Melffy Staring Contest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 Beast monster in your hand; add 1 \"Melffy\" monster with a different name from your Deck or GY to your hand and place that revealed monster on the bottom of the Deck. At the start of your opponent's Battle Phase: You can reveal any number of \"Melffy\" monsters in your hand and keep th",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "melffy" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
