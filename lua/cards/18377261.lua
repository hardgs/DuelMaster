-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18377261, "Ha-Re the Sword Mikanko", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Equip Card becomes equipped to this card: You can add 1 \"Mikanko\" Equip Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mikanko" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
