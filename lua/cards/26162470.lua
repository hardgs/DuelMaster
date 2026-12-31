-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26162470, "Fandora, the Flying Fighting Furtress", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is always treated as a card \"Fur Hire\".)\nMonsters \"Fur Hire\" you control gain 300 ATK for each monster \"Fur Hire\" you control with a different name.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "fur hire" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can add 1 monster \"Fur Hire\" from your Deck to your hand, then discard 1 card. If a face-up monster(s) \"Fur Hire\" you control is destroyed by an opponent's card effect (except during the Damage Step): You can Special Summon 1 monster \"Fur Hire\" from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
