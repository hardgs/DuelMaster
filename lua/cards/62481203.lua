-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62481203, "Trickstar Festival", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 2 \"Trickstar Tokens\" (Fairy/LIGHT/Level 1/ATK 0/DEF 0). If a \"Trickstar\" monster(s) you control that was Special Summoned from the Extra Deck would be destroyed by battle or card effect, you can banish this card from your GY instead. You cannot Normal or Special Summon monsters the tu",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Trickstar Tokens", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "trickstar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
