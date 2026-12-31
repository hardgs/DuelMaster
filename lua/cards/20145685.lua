-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20145685, "Xyz Armor Fortress", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach up to 2 materials from this card; add \"Armored Xyz\" cards with different names from your Deck to your hand, equal to the number detached.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "armored xyz" }, isXyz = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
