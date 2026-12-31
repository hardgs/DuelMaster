-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63881033, "Marshalling Field", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can declare a Level from 5 to 9; all Level 5 or higher Machine monsters you control become that Level. If a Machine Xyz Monster(s) you control would be destroyed, you can send this card to the GY instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    description = "If this card is sent from the field to the GY: You can add 1 \"Rank-Up-Magic Argent Chaos Force\" from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "rank-up-magic argent chaos force" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
