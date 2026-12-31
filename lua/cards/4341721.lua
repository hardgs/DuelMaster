-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4341721, "Hallo-Ween!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Hallo, the Spirit of Tricks\" or \"Ween, the Spirit of Treats\" from your Deck or GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "hallo, the spirit of tricks", "ween, the spirit of treats" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
