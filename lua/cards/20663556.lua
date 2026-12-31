-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20663556, "Substitoad", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 monster to Special Summon 1 \"Frog\" monster from your Deck, except \"Frog the Jam\".",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "frog" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "\"Frog\" monsters, except \"Frog the Jam\", cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ names = { " monsters, except " }, kind = "monster" }, t, g) end,
  }
end)
