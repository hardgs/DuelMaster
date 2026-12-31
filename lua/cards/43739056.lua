-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43739056, "Amanokujaki", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase of this card's owner (Quick Effect): You can give control of this card to your opponent, then you (the activating player) can make this card become any Attribute until the end of the next turn.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "self", n = { min = 1, max = 99, all = true } }, who = "opponent" })
    end,
  }
end)
