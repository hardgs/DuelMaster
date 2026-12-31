-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52962804, "Dragunity Draft", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can target 1 Level 4 or lower \"Dragunity\" monster in your GY; add it to your hand. If your \"Dragunity\" monster whose original Level is 5 or higher attacks, it is unaffected by your opponent's card effects until the end of the Damage Step.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dragunity" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
