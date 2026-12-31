-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92353449, "Red-Eyes Insight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 \"Red-Eyes\" monster from your hand or Deck to the Graveyard; add 1 \"Red-Eyes\" Spell/Trap Card from your Deck to your hand, except \"Red-Eyes Insight\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "red-eyes" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
