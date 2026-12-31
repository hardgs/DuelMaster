-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42940335, "Mimighoul Throne", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can detach 1 material from this card; Special Summon 1 \"Mimighoul Master\" from your hand, Deck or GY.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "mimighoul master" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During the Main Phase (Quick Effect): You can target 1 \"Mimighoul Master\" you control; equip this card to it as an Equip Spell that gives it 1000 ATK, then you can return cards from the field to the hand, up to the number of materials this card had.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "mimighoul master" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
