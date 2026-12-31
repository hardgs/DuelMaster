-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72228247, "Crusadia Magius", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Effect Monster is Special Summoned to the zone this card points to (except during the Damage Step): You can add 1 \"Crusadia\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "crusadia" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
