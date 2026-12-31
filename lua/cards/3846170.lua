-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3846170, "Karakuri Soldier mdl 236 \"Nisamu\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can Special Summon 1 Level 4 or lower \"Karakuri\" monster from your Deck in face-up Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "karakuri" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
