-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70485614, "Decisive Battle of Golgonda", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a card(s) you control would be destroyed by battle or card effect, you can send 1 Fusion Monster that mentions \"Fallen of Albaz\" as material from your Extra Deck to the GY, instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "fallen of albaz" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if you have \"Fallen of Albaz\" on your field or in your GY: You can Special Summon 1 \"Springans\" monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "springans" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
