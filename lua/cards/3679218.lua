-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3679218, "Knightmare Mermaid", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "1 \"Knightmare\" monster, except \"Knightmare Mermaid\"\nIf this card is Link Summoned: You can discard 1 card; Special Summon 1 \"Knightmare\" monster from your Deck, then, if this card was co-linked when this effect was activated, you can draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "knightmare" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Monsters on the field lose 1000 ATK/DEF, unless they are co-linked.",
    stat = { atk = -1000, def = -1000 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
