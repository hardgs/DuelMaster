-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20855340, "Evoltile Pleuro", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card you control is destroyed and sent to your Graveyard: You can Special Summon 1 \"Evolsaur\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "evolsaur" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
