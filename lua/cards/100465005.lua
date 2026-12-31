-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465005, "Cyber Thuban", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 Machine \"Cyber\" monster from your Deck to your hand, except \"Cyber Thuban\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cyber" }, race = "Machine", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can activate this effect; your opponent cannot activate cards or effects when you Special Summon a Level 10 LIGHT Machine monster(s) this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "LIGHT", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
