-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86319972, "Gamma Summon", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 \"Aleister\" monster or 1 Fusion Monster from your GY; Special Summon 1 \"Invoked\" monster from your Extra Deck, ignoring its Summoning conditions, but banish it during the End Phase. If a monster is banished face-up, while this card is in your GY (except during the Damage Step): You can banis",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "aleister" }, kind = "monster", isFusion = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "invoked" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
