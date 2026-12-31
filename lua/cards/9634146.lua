-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9634146, "Signal Warrior", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, during the Standby Phase: Place 1 Signal Counter on each face-up card in the Field Zone, also place 1 on this card. This card with a Signal Counter(s) cannot be destroyed by battle or your opponent's card effects. Once per turn: You can remove 4, 7, or 10 Signal Counters from anywhere",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Signal", n = 1, sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
