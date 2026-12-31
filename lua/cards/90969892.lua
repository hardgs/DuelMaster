-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90969892, "Tribe Drive", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have 3 or more different Monster Types on your field: You can choose 3 monsters from your Deck with different Types from each other but with the same Types as the monsters you control, then, your opponent randomly chooses 1 for you to either add to your hand or Special Summon, also place the ",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
