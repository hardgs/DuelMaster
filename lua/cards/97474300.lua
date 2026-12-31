-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97474300, "Duelist Genesis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a Tuner on your field or in your GY: Add 1 \"Synchro\" Spell/Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "synchro" }, kind = "spelltrap", isSynchro = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
