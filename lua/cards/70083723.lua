-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70083723, "Naturia Dragonfly", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a monster that has 2000 or more ATK.",
    props = { "indestructible_battle" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each \"Naturia\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "naturia" }, kind = "monster" } }, g) end },
  }
end)
