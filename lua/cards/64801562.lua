-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64801562, "Heart of Clear Water", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "destroyed",
    description = "If the equipped monster's ATK is 1300 or higher, this card is destroyed. The monster equipped with this card is not destroyed as a result of battle or by the effect of a card that targets the monster. (Damage calculation is applied normally.)",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1300 })
    end,
  }
end)
