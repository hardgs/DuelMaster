-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63018036, "Iron Core Immediate Disposal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select and send 1 \"Iron Core of Koa'ki Meiru\" from your Deck to your Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
