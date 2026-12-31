-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86377375, "Ahrima, the Wicked Warden", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; add 1 \"Lair of Darkness\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "lair of darkness" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 DARK monster; draw 1 card, or, if you Tributed a DARK monster other than this card to activate this effect, you can add 1 DARK monster with 2000 or more DEF from your Deck to your hand, instead.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", defMin = 2000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
