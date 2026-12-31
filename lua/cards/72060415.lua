-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72060415, "Deep Sea Aria", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 WATER monster from your GY; add 1 Level 4 or lower Sea Serpent monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Sea Serpent", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
