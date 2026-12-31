-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68829754, "Eldlixir of Black Awakening", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Special Summon 1 Zombie monster from your hand or Deck in Defense Position, but if you control no \"Eldlich\" monsters, you can only Special Summon \"Eldlich\" monsters with this effect. For the rest of this turn after this card resolves, you cannot Special Summon monsters, except Zombie monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; Set 1 \"Golden Land\" Spell/Trap directly from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "golden land" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
