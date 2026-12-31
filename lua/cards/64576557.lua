-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64576557, "Triamid Loading", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Field Spell is placed face-up in the Field Zone: You can add 1 \"Triamid\" Spell/Trap from your Deck to your hand, except \"Triamid Loading\". If a face-up Rock monster(s) you control is destroyed by battle or an opponent's card effect: You can Special Summon 1 \"Triamid\" monster with a different na",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "triamid" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "triamid" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
