-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62480168, "Amazoness Hot Spring", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can take 1 \"Amazoness\" monster from your Deck, and either add it to your hand or (if it is a Pendulum Monster) place it in your Pendulum Zone. When you take battle damage while you control an \"Amazoness\" Monster Card: You can gain LP equal to the damage you took.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
