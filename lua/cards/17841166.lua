-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17841166, "Magnet Force", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This turn, all monsters on the field whose original Types are Machine or Rock, are unaffected by your opponent's monster effects (except their own).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
