-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84031359, "Darklord Gulgolet", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 2 \"Darklord Tokens\" (Fairy/DARK/Level 6/ATK 0/DEF 0), also you cannot Special Summon for the rest of this turn, except Fairy monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Darklord Tokens", atk = 0, def = 0, level = 6, attribute = "DARK" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can add 1 \"Darklord\" card, except \"Darklord Gulgolet\", or 1 \"Forbidden\" Quick-Play Spell, from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "darklord", "darklord gulgolet", "forbidden" }, kind = "spell", isQuickPlay = true, exclude = "darklord gulgolet" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
