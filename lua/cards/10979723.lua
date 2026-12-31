-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10979723, "Amazoness Tiger", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 400 ATK for each \"Amazoness\" monster you control.",
    stat = { atk = function(g, t) return 400 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { names = { "amazoness" }, kind = "monster" } }, g) end },
  }
end)
