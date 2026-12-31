-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3149401, "Ultimate Dragon of Pride and Soul", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent has 25 or more cards in their GY: You can destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
