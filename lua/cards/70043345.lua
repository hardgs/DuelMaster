-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70043345, "U.A. Penalty Box", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Damage Step, if your \"U.A.\" monster battles an opponent's monster: You can banish that opponent's monster until your opponent's 2nd End Phase. Penalty Box\" once per turn.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your Graveyard; add 1 \"U.A.\" Spell Card from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "u.a." }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
