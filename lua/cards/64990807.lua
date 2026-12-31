-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64990807, "Magic Triangle of the Ice Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 3 \"Ice Barrier\" monsters with different names in your hand to select 1 card your opponent controls. Destroy the opponent's card and Special Summon 1 \"Ice Barrier\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "ice barrier" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
