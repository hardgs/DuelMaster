-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24845628, "Magicalized Duston Mop", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card you control is destroyed by an opponent's card effect and sent to your Graveyard: You can add 1 \"Duston\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "duston" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
