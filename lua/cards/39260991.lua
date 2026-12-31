-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39260991, "Aquaactress Tetra", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can add 1 \"Aquarium\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "aquarium" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
