-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5829717, "Dark Magician the Knight of Dragon Magic", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your monster destroys an opponent's monster by battle: You can inflict damage to your opponent equal to the destroyed monster's original ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can Special Summon both 1 \"Dark Magician\" and 1 \"Gaia the Dragon Champion\" from your hand, Deck, Extra Deck, and/or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dark magician", "gaia the dragon champion" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
