-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92053608, "Aquaactress Arowana", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can add 1 \"Aquaactress\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "aquaactress" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
