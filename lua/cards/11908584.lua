-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11908584, "Guardragon Corewakening", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Effect Monster from your hand to the GY; Special Summon 1 Level 4 or lower Dragon Normal Monster from your hand, Deck, or GY, in Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { kind = "monster", isEffect = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
