-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6390406, "Emblem of Dragon Destroyer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Buster Blader\" from your Deck or Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "buster blader" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
