-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54040484, "Chaos Core", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When either player activates a card or effect that targets this card, or when your opponent's monster targets it for an attack (Quick Effect): You can send up to 1 each of \"Uria, Lord of Searing Flames\", \"Hamon, Lord of Striking Thunder\", and \"Raviel, Lord of Phantasms\" from your hand and/or Deck to",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Phantasm", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
