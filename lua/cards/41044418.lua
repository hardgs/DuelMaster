-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41044418, "Millennium Revelation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Divine-Beast monster from your hand to the GY; add 1 \"Monster Reborn\" from your Deck or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { race = "Divine-Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "monster reborn" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this face-up card to the GY; this turn, you can Special Summon \"The Winged Dragon of Ra\" from your GY with \"Monster Reborn\", ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "the winged dragon of ra" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase of the turn this effect was activated, you must send \"The Winged Dragon of Ra\" you control that was Special Summoned with \"Monster Reborn\" to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "the winged dragon of ra", "monster reborn" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
