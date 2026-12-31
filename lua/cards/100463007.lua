-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100463007, "Dragon's Orb", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The activation and effects of Dragon monster effects activated on your field cannot be negated this turn. If you control a Dragon monster that is a Normal Monster or whose effects are negated: You can banish this card from your GY; add 2 Dragon monsters from your Deck to your hand with the same ATK/",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
