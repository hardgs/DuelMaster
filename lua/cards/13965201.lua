-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13965201, "Ghost Meets Girl - A Shiranui's Story", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a monster: Discard 1 Zombie monster; Special Summon 1 \"Shiranui\" monster with a different name from your Deck or GY, also you cannot Special Summon monsters, except Zombie monsters, for the rest of this turn after this card resolves.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Zombie", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "shiranui" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
