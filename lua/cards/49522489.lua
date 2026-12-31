-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49522489, "Beelze Frog", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each \"T.A.D.P.O.L.E.\" in your Graveyard.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
