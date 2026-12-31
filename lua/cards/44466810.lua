-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44466810, "Lord of the Tachyon Galaxy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase: Detach 1 material from your \"Galaxy-Eyes\" Xyz Monster; shuffle all monsters your opponent controls into the Deck that were Normal or Special Summoned this turn. If you control a \"Number C\" monster, this card's activation and effect cannot be negated.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
