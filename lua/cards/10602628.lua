-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10602628, "Blackwing - Boreastorm the Wicked Wind", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can send 1 \"Blackwing\" monster from your Deck to the GY, and if you do, this card's Level becomes the same as that monster's.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "blackwing" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys a monster by battle and sends it to the GY: You can banish 1 \"Blackwing\" monster from your GY or face-up field, except the destroyed monster; Special Summon the destroyed monster to your field in Defense Position.",
    condition = function(g) return kit.self_ok(g, "by") end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "blackwing" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
