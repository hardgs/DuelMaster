-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78217065, "Evolution End Burst", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Overload Fusion\" from your Deck to your hand. If you Fusion Summon a monster this turn with \"Overload Fusion\", using 6 or more monsters as material, that monster can attack a number of times each Battle Phase this turn, up to the number of monsters used as its Fusion Materials. For the rest o",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "overload fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
