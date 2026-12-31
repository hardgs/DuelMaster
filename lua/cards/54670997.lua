-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54670997, "Gold Pride - Better Luck Next Time!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Gold Pride\" monster from your Deck to your hand, and if you do, lose LP equal to its ATK. If a face-up \"Gold Pride\" monster(s) you control that was Special Summoned from the Extra Deck returns to the Extra Deck (except during the Damage Step): You can draw",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gold pride" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
