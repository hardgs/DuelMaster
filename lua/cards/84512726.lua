-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84512726, "Zenet Revelator Nefertari", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send it to the GY; show up to 2 Normal Monster Cards from your hand, Deck, face-up field, and/or GY, then Set that many \"Zenet\" Spells from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "zenet" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can banish this card from your GY; equip 1 Normal Monster from your GY to 1 Ritual Monster you control as an Equip Spell.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
