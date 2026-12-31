-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51566770, "Infernity Guardian", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you have no cards in your hand, this face-up card cannot be destroyed by battle or by card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
