-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33574806, "Elemental HERO Escuridao", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each \"Elemental HERO\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "elemental hero" }, kind = "monster" } }, g) end },
  }
end)
