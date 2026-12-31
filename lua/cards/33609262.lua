-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33609262, "Tenacity of the Monarchs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 monster in your hand with 2400 ATK & 1000 DEF, or 2800 ATK & 1000 DEF; add 1 \"Monarch\" Spell/Trap Card from your Deck to your hand, except \"Tenacity of the Monarchs\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "monarch" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
