-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40428851, "Ancient Warriors - Virtuous Liu Xuan", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you control another \"Ancient Warriors\" monster, your opponent's monsters cannot target this card for attacks. You can only use each of the following effects of \"Ancient Warriors - Virtuous Liu Xuan\" once per turn.\n\u{25cf} If your opponent controls more monsters than you do: You can send 1 card from ",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient warriors" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
