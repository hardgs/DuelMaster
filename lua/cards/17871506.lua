-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17871506, "Meteor Dragon Red-Eyes Impact", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} Other \"Red-Eyes\" monsters you control cannot be destroyed by battle or card effe",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "red-eyes" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "red-eyes" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
