-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65276253, "B.L.A.C.K. Parfait", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add 1 \"Magician Girl\" monster from your Deck to your hand. Parfait\" once per turn. If your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can Special Summon 1 \"Magician Girl\" monster from your hand with a different Attribute from ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magician girl" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "magician girl" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
