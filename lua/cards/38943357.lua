-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38943357, "Spell Power Mastery", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Endymion\" card from your Deck to your hand, then you can count the number of \"Spell Power Mastery\" and \"Spell Power Grasp\" you control and/or have in your GY, and place that many Spell Counters among card(s) you control that you can place a Spell Counter on.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "endymion" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
