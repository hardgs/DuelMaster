-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56641453, "Cocoon Veil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate by Tributing 1 face-up \"Chrysalis\" monster. This turn, any damage to a player caused by an effect becomes 0. Special Summon 1 \"Neo-Spacian\" monster written on the \"Chrysalis\" monster you Tributed from your hand, Deck or from either player's Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "neo-spacian", "chrysalis" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
