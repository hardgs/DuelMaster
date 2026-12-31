-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38356857, "Gishki Grimness", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 \"Gishki\" monster from your Deck, except \"Gishki Grimness\", also you can only declare attacks with Ritual Monsters until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gishki" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
