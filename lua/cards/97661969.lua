-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97661969, "Aussa the Earth Charmer, Immovable", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Familiar-Possessed\" card.)\nYou can target 1 EARTH monster in your opponent's GY; Special Summon it to your zone this card points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { attribute = "EARTH", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Link Summoned card is destroyed by battle, or is destroyed by an opponent's card effect while in its owner's Monster Zone: You can add 1 EARTH monster with 1500 or less DEF from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "EARTH", kind = "monster", defMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
