-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24573625, "Deskbot 008", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each \"Deskbot\" card in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "deskbot" } } }, g) end },
  }
end)
