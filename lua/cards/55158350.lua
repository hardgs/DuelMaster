-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55158350, "Fusion Draft", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card, then reveal 1 Fusion Monster in your Extra Deck; add 1 of the Fusion Materials whose names are mentioned on that revealed monster from your Deck or GY to your hand, except the discarded card, then you can add a second such card to your hand, if the first card added was a Normal Monst",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
