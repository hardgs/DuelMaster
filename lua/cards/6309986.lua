-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6309986, "Five Star Twilight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If the only monster you control is 1 Level 5 monster: Tribute that monster; Special Summon 5 monsters (1 \"Kuribah\", 1 \"Kuribee\", 1 \"Kuriboo\", 1 \"Kuribeh\", and 1 \"Kuriboh\") from your hand, Deck, and/or GY, but they cannot be Tributed for a Tribute Summon.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "kuribah", "kuribee", "kuriboo", "kuribeh", "kuriboh" }, kind = "monster" }, n = { min = 5, max = 5 } }, pos = "attack" })
    end,
  }
end)
