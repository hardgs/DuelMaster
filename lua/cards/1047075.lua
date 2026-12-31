-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1047075, "Fighting Flame Swordsman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Spell/Trap that mentions \"Flame Swordsman\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "flame swordsman" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can send 1 \"Flame Swordsman\" or 1 monster that mentions it from your Deck or Extra Deck to the GY, except \"Fighting Flame Swordsman\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "flame swordsman" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
