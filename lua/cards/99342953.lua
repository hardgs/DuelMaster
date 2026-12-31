-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99342953, "Code A Ancient Ruins", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a face-up \"Alien\" monster(s) is destroyed, place 1 A-Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can remove 2 A-Counters from anywhere on the field to Special Summon 1 \"Alien\" monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 2, sel = { t = "cards", who = "both", where = "grave", filter = { names = { "alien" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
