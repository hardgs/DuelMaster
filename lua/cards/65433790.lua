-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65433790, "Battle Royal Mode - Joining", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by targeting 1 Effect Monster on the field. The first two times that monster would be destroyed by battle each turn, it is not destroyed. When it is destroyed by battle, the player that destroyed it gains 2000 LP. If the turn player's opponent takes battle or effect damage: Activa",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
