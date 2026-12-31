-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25935625, "Jiaotu, Darkness of the Yang Zing", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card you control is destroyed by battle or card effect and sent to your Graveyard: You can Special Summon 1 \"Yang Zing\" monster from your Deck in Attack Position, except \"Jiaotu, Darkness of the Yang Zing\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yang zing" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you control no other monsters: You can send 2 \"Yang Zing\" cards from your hand to the Graveyard; Special Summon 1 \"Yang Zing\" monster with 0 ATK and 1 \"Yang Zing\" monster with 0 DEF from your Deck, but banish them during the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 2, filter = { names = { "yang zing" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yang zing" }, kind = "monster", atk = 0, def = 0 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
