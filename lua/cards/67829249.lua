-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67829249, "Ancient Gear Drill", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control an \"Ancient Gear\" monster: Discard 1 card; Set 1 Spell Card directly from your Deck. This turn, that Spell Card cannot be activated.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
