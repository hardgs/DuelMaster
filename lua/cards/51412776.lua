-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51412776, "Heritage of the Chalice", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Add 1 \"Noble Knight\" monster or 1 \"Noble Arms\" card from your Deck or GY to your hand. If your \"Noble Knight\" monster equipped with a \"Noble Arms\" Equip Spell is destroyed by battle and sent to the GY, while this card is in your GY: You can add this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
