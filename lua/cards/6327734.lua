-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6327734, "Hu-Li the Jewel Mikanko", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If either player equips an Equip Card(s) to this card: You can add 1 \"Mikanko\" Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mikanko" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
