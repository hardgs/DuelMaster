-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56347375, "Ignis Phoenix, the Dracoslayer", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can shuffle 1 face-up Pendulum Monster from your Extra Deck into the Deck, then add 1 non-Pendulum \"Dracoslayer\" or \"Igknight\" monster from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dracoslayer", "igknight" }, kind = "monster", isPendulum = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
