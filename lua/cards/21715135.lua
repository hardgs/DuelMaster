-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21715135, "Gagaga Academy Emergency Network", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a monster and you control no monsters: Special Summon 1 \"Gagaga\" monster from your Deck. You cannot Special Summon any other monsters, except by Xyz Summon, during the turn you activate this card.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gagaga" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
