-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64753988, "Cyberdark Realm", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Cyberdark\" monster from your Deck to your hand, with a different name from the cards in your GY.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cyberdark" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 \"Cyberdark\" monster. If you equip a monster from your GY by the effect of a \"Cyberdark\" monster that activated when it was Normal or Special Summoned, you can equip from your opponent's GY instead.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
