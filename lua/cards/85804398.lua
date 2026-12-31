-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85804398, "The Sun God Leading Down into Darkness", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card was activated this turn: You can add 1 \"Sun God\" monster from your Deck to your hand. If a monster(s) is destroyed by battle: Its controller takes damage equal to its original ATK, then if you have \"The Winged Dragon of Ra\" in your GY, you gain 1000 LP.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sun god" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
