-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11743119, "Union Rider", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can take control of up to 1 Union Monster that is currently a monster on your opponent's side of the field, and equip it to this card.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
