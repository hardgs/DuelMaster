-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26232916, "Hidden Village of Ninjitsu Arts", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Ninja\" monster is Summoned to your field: You can target 1 \"Ninja\" monster or 1 \"Ninjitsu Art\" card in your GY; add it to your hand, but you cannot activate cards, or the effects of cards, with that name for the rest of this turn. If a \"Ninja\" monster(s) or \"Ninjitsu Art\" card(s) you control w",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ninja", "ninjitsu art" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
