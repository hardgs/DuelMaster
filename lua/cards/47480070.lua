-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47480070, "Amazoness Paladin", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each \"Amazoness\" monster you control.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { names = { "amazoness" }, kind = "monster" } }, g) end },
  }
end)
