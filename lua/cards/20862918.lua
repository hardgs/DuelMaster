-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20862918, "Cross Breed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 2 monsters from your hand and/or face-up field with the same original Type and Attribute, but different names; add 1 monster with the same original Type and Attribute as those monsters, but a different name, from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
