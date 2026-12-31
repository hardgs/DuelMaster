-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44352516, "Cyberdark Inferno", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "\"Cyberdark\" Effect Monsters you control that are equipped with an Equip Card cannot be destroyed by your opponent's card effects, also your opponent cannot target them with card effects. You can target 1 \"Cyberdark\" monster you control; return it to the hand, then, immediately after this effect reso",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "cyberdark" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's control is destroyed by an opponent's card effect: You can add 1 \"Polymerization\" Spell or \"Fusion\" Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization", "fusion" }, kind = "spell", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
