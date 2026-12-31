-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12931061, "U.A. Hyper Stadium", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card is always treated as a \"F.A.\" card.)\nWhen this card is activated: You can add 1 \"U.A.\" or \"F.A.\" monster from your Deck to your hand, OR add 1 \"U.A. Stadium\" from your GY to your hand. You can reveal 1 Field Spell in your hand and pay 1000 LP; you can Normal Summon 1 \"U.A.\" or \"F.A.\" mons",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "u.a.", "f.a." }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "u.a. stadium" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
