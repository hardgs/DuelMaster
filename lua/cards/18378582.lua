-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18378582, "Archlord Zerato", function(c)
  c:ignition{
    range = { "hand" },
    description = "If \"The Sanctuary in the Sky\" is on your side of the field, by discarding 1 LIGHT Monster Card from your hand to the Graveyard, destroy all monsters on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
