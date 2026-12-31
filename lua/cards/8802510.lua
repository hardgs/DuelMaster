-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8802510, "PSY-Framelord Lambda", function(c)
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Psychic monster you control is banished face-up while you control this monster (except during the Damage Step): You can activate this effect; during the End Phase of this turn, add 1 \"PSY-Frame\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "psy-frame" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
