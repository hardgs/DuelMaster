-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52913738, "Ritual of Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card is used to Ritual Summon \"Garlandolf, King of Destruction\". You must also Tribute monsters whose total Levels equal 7 or more from the field or your hand.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "hand", "deck" }, filter = { names = { "garlandolf, king of destruction" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase, you can remove from play this card from your Graveyard. If you do, during this turn, any monster destroyed by battle with a Ritual Monster you control will be returned to the top of the Deck instead of being sent to the Graveyard.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
